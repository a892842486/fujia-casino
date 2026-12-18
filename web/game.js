(() => {
  "use strict";

  const STARTING_BALANCE = 10000;
  const MAX_STAKE_PER_BET = 1000;
  const CHIP_VALUE = 100;
  const SESSION_ROUNDS = 3;
  const SHUFFLE_MS = 2300;
  // 原作台詞只確認「十賭九輸」的嘲諷，十賭九勝的玩法效果未確認；保持停用。
  const TEN_BETS_NINE_WINS = Object.freeze({ enabled: false, effect: null });
  const BETS = [
    { id: "odd", label: "單", group: "單雙", odds: 2 },
    { id: "even", label: "雙", group: "單雙", odds: 2 },
    { id: "left", label: "左碗", group: "碗位", odds: 3 },
    { id: "center", label: "中碗", group: "碗位", odds: 3 },
    { id: "right", label: "右碗", group: "碗位", odds: 3 },
    ...Array.from({ length: 6 }, (_, index) => ({ id: `face-${index + 1}`, label: `${index + 1} 點`, group: "骰子點數", odds: 6 }))
  ];
  const BET_ZONES = {
    odd: [19.1, 46.8, 31.2, 15], even: [52.6, 46.8, 28.8, 15],
    left: [18.8, 63, 20.2, 15.3], center: [39, 63, 21.9, 15.3], right: [60.9, 63, 20.6, 15.3],
    "face-1": [17.4, 79.8, 9.2, 12.2], "face-2": [27.5, 79.8, 10.2, 12.2], "face-3": [38.8, 79.8, 11, 12.2],
    "face-4": [50.3, 79.8, 11.2, 12.2], "face-5": [61.9, 79.8, 10.4, 12.2], "face-6": [72.8, 79.8, 9.6, 12.2]
  };
  const SOUND_FILES = {
    dice: "Dice_dice.wav",
    open: "Dice_out.wav",
    win: "Dice_win.wav",
    lose: "Dice_lose.wav",
    money: "Dice_pmoney.wav",
    done: "Dice_done.wav"
  };
  const sounds = Object.fromEntries(Object.entries(SOUND_FILES).map(([key, file]) => [key, new Audio(`assets/${file}`)]));
  Object.values(sounds).forEach(sound => { sound.preload = "auto"; sound.volume = 0.38; });

  const state = {
    balance: STARTING_BALANCE,
    phase: "betting",
    roundsLeft: SESSION_ROUNDS,
    bets: Object.fromEntries(BETS.map(bet => [bet.id, 0])),
    lastResult: null,
    soundOn: true
  };
  const $ = selector => document.querySelector(selector);
  const zonesRoot = $("#bet-zones");

  function fmt(value) { return Math.trunc(value).toLocaleString("zh-TW"); }
  function totalBets(bets = state.bets) { return Object.values(bets).reduce((sum, amount) => sum + amount, 0); }
  function playSound(key) {
    if (!state.soundOn || !sounds[key]) return;
    sounds[key].currentTime = 0;
    sounds[key].play().catch(() => {});
  }
  function getRandomInt(max) {
    if (globalThis.crypto?.getRandomValues) {
      const ceiling = Math.floor(256 / max) * max;
      const bytes = new Uint8Array(1);
      do { crypto.getRandomValues(bytes); } while (bytes[0] >= ceiling);
      return bytes[0] % max;
    }
    return Math.floor(Math.random() * max);
  }
  function makeBets() { return Object.fromEntries(BETS.map(bet => [bet.id, 0])); }
  function setFeedback(message, error = false) {
    $("#stage-banner").textContent = message;
    $("#stage-banner").classList.toggle("error", error);
  }
  function renderBetZones() {
    zonesRoot.innerHTML = BETS.map(bet => {
      const [x, y, w, h] = BET_ZONES[bet.id];
      const markerX = bet.id === "even" ? 46 : 50;
      return `<div class="bet-target" style="--x:${x}%;--y:${y}%;--w:${w}%;--h:${h}%;--mx:${markerX}%">
        <button class="bet-zone" type="button" data-bet="${bet.id}" aria-label="${bet.label}，左鍵押 ${CHIP_VALUE} 兩，右鍵撤回 ${CHIP_VALUE} 兩"></button>
        <span class="stake-marker" hidden><span class="coin-chip" aria-hidden="true"></span><span class="stake-amount"></span></span>
      </div>`;
    }).join("");
  }
  function setDiePosition(position = "center") {
    const positions = { left: "31.7%", center: "50%", right: "68.3%" };
    $("#dice-area").style.left = positions[position] || positions.center;
  }
  function updateDie(face, visible) {
    const die = $("#die");
    die.innerHTML = "";
    die.classList.toggle("visible", visible);
    die.setAttribute("aria-label", visible ? `骰子 ${face} 點` : "尚未揭曉");
    const layouts = { 1: [5], 2: [1, 9], 3: [1, 5, 9], 4: [1, 3, 7, 9], 5: [1, 3, 5, 7, 9], 6: [1, 3, 4, 6, 7, 9] };
    if (visible) layouts[face].forEach(position => {
      const pip = document.createElement("span");
      pip.className = `pip p${position}`;
      die.append(pip);
    });
  }
  function updateStage() {
    $("#stage-balance").textContent = fmt(state.balance);
    const labels = { betting: "下注中", shuffling: "洗牌中", complete: "本次已滿三局" };
    $("#stage-state").textContent = labels[state.phase];
    $("#stage-rounds").textContent = state.phase === "complete" ? "三局已盡" : `剩餘 ${state.roundsLeft} 局`;
    const total = totalBets();
    BETS.forEach(bet => {
      const amount = state.bets[bet.id];
      const button = document.querySelector(`[data-bet="${bet.id}"]`);
      if (button) {
        button.classList.toggle("has-bet", amount > 0);
        button.disabled = state.phase !== "betting";
        button.setAttribute("aria-label", `${bet.label}，目前下注 ${fmt(amount)} 兩；左鍵增加 ${CHIP_VALUE} 兩，右鍵減少 ${CHIP_VALUE} 兩`);
        const marker = button.parentElement.querySelector(".stake-marker");
        marker.hidden = amount === 0;
        if (amount > 0) {
          const count = Math.min(10, amount / CHIP_VALUE);
          const coin = marker.querySelector(".coin-chip");
          coin.style.backgroundPosition = `${(count - 1) * 100 / 9}% 0%`;
          marker.querySelector(".stake-amount").textContent = `${fmt(amount)} 兩`;
        }
      }
    });
    $("#leave-button").disabled = state.phase === "shuffling";
    $("#deal-button").disabled = state.phase !== "betting" || total === 0;
    $("#clear-bets").disabled = state.phase !== "betting" || total === 0;
  }
  function adjustBet(id, delta) {
    if (state.phase !== "betting") return;
    const current = state.bets[id];
    const next = Math.max(0, Math.min(MAX_STAKE_PER_BET, current + delta));
    if (next === current) {
      setFeedback(current >= MAX_STAKE_PER_BET ? `單項下注上限為 ${fmt(MAX_STAKE_PER_BET)} 兩。` : "下注已經是 0 兩。", true);
      return;
    }
    if (delta > 0 && state.balance < CHIP_VALUE) {
      setFeedback(`銀兩不足：目前僅剩 ${fmt(state.balance)} 兩。`, true);
      return;
    }
    state.bets[id] = next;
    state.balance -= delta;
    $("#stage-banner").textContent = "";
    $("#stage-banner").classList.remove("error");
    if (delta > 0) playSound("money");
    render();
  }
  function resetSession() {
    if (state.phase === "shuffling") return;
    state.balance += totalBets();
    state.roundsLeft = SESSION_ROUNDS;
    state.bets = makeBets();
    state.lastResult = null;
    state.phase = "betting";
    setDiePosition();
    updateDie(0, false);
    document.querySelectorAll(".bowl-slot").forEach(slot => slot.classList.remove("lifted"));
    $("#stage-banner").textContent = "";
    $("#stage-banner").classList.remove("error");
    playSound("done");
    render();
  }
  function matches(bet, result) {
    if (bet.id === "odd") return result.face % 2 === 1;
    if (bet.id === "even") return result.face % 2 === 0;
    if (bet.id === "left" || bet.id === "center" || bet.id === "right") return bet.id === result.position;
    return bet.id === `face-${result.face}`;
  }
  function startRound() {
    const stake = totalBets();
    if (state.phase !== "betting") return;
    if (stake === 0) { setFeedback("請先選擇至少一項下注。", true); return; }
    const result = { face: getRandomInt(6) + 1, position: ["left", "center", "right"][getRandomInt(3)] };
    result.bets = BETS.filter(bet => state.bets[bet.id] > 0).map(bet => ({ ...bet, stake: state.bets[bet.id], won: matches(bet, result) }));
    result.stake = stake;
    // 洗牌開始前先鎖定實際結果；動畫只展示這個既定結果。
    state.roundsLeft -= 1;
    state.lastResult = result;
    state.phase = "shuffling";
    $("#stage-banner").textContent = "";
    $("#stage-banner").classList.remove("error");
    $("#bowls").classList.add("shuffling");
    updateDie(result.face, false);
    playSound("dice");
    render();
    state.shuffleTimer = setTimeout(() => settleRound(result), SHUFFLE_MS);
  }
  function settleRound(result) {
    if (state.phase !== "shuffling") return;
    $("#bowls").classList.remove("shuffling");
    $("#bowls").querySelector(`[data-position="${result.position}"]`).classList.add("lifted");
    setDiePosition(result.position);
    updateDie(result.face, true);
    playSound("open");
    const returns = result.bets.reduce((sum, bet) => sum + (bet.won ? bet.stake * bet.odds : 0), 0);
    result.returns = returns;
    result.net = returns - result.stake;
    result.won = returns > 0;
    state.balance += returns;
    state.bets = makeBets();
    state.phase = state.roundsLeft > 0 ? "betting" : "complete";
    const positionName = { left: "左碗", center: "中碗", right: "右碗" }[result.position];
    const resultText = `${result.face} 點・${positionName}｜返還 ${fmt(returns)} 兩・淨 ${result.net > 0 ? "+" : ""}${fmt(result.net)} 兩`;
    setFeedback(resultText, !result.won);
    playSound(result.won ? "win" : "lose");
    render();
  }
  function render() {
    updateStage();
  }

  zonesRoot.addEventListener("click", event => {
    const betButton = event.target.closest("[data-bet]");
    if (betButton) adjustBet(betButton.dataset.bet, CHIP_VALUE);
  });
  zonesRoot.addEventListener("contextmenu", event => {
    const betButton = event.target.closest("[data-bet]");
    if (!betButton) return;
    event.preventDefault();
    adjustBet(betButton.dataset.bet, -CHIP_VALUE);
  });
  $("#deal-button").addEventListener("click", startRound);
  $("#clear-bets").addEventListener("click", () => {
    state.balance += totalBets();
    state.bets = makeBets();
    $("#stage-banner").textContent = "";
    $("#stage-banner").classList.remove("error");
    render();
  });
  $("#leave-button").addEventListener("click", resetSession);
  $("#sound-toggle").addEventListener("click", event => {
    state.soundOn = !state.soundOn;
    event.currentTarget.setAttribute("aria-pressed", String(state.soundOn));
    event.currentTarget.innerHTML = `<span class="sound-icon">♫</span><span>音效${state.soundOn ? "開" : "關"}</span>`;
    if (state.soundOn) playSound("money");
  });

  renderBetZones();
  setDiePosition();
  updateDie(0, false);
  render();
  // 保留原作效果獨立設定，不將未確認的「十賭九勝」套入機率。
  void TEN_BETS_NINE_WINS;
})();


