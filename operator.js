// ==========================================
// EJAZ AI - AUTOMATIC OPERATOR SOFTWARE v2.0
// 24/7 Auto Reply + Auto Post + Auto Welcome
// ==========================================

const EjazOperator = {
  // SETTINGS - Yahan apna naam / number badlo
  config: {
    ownerName: "Ejaz Ul Haq Dar",
    whatsapp: "923411699901",
    instagram: "@ejazulhaqdar",
    autoReply: true,
    autoWelcome: true,
    autoPost: true,
    workingHours: "24/7",
    language: "roman-urdu"
  },

  // 1. AUTO WELCOME - Jo bhi website kholega, usko welcome
  welcome() {
    setTimeout(() => {
      this.say("Assalam-o-Alaikum! 👋 Main Ejaz AI Operator hun. Aapki kya madad kar sakta hun?");
    }, 1500);
    setTimeout(() => {
      this.say("💡 Tip: Neeche Gallery me 29 Photos hain. 'Mission' likh kar bhejo, mission bata dunga!");
    }, 5000);
  },

  // 2. AUTO REPLY - BRAIN
  brain(msg) {
    msg = msg.toLowerCase();
    if (msg.includes("salam") || msg.includes("hello") || msg.includes("hi") || msg.includes("aoa"))
      return "Walaikum Assalam! Kaise hain aap? 😊 Pakistan Zindabad! 🇵🇰 Batao kya jan'na hai?";
    if (msg.includes("mission") || msg.includes("duty"))
      return "🎯 Mission: Pakistan ki khidmat. Morning Parade 08:00, Guard Duty 18:00. Duty • Honour • Pakistan!";
    if (msg.includes("kashmir"))
      return "🏔️ Main Azad Kashmir se hun. Kashmir meri jaan hai! Pakistan Zindabad! 🇵🇰";
    if (msg.includes("photo") || msg.includes("gallery") || msg.includes("pic"))
      return "📸 Gallery me 29 Photos hain, neeche scroll karo. Sab Photos hain, koi Video nahi!";
    if (msg.includes("follow") || msg.includes("instagram") || msg.includes("tiktok"))
      return "📸 Instagram: @ejazulhaqdar | 🎵 TikTok: @fojiboy512 - Follow kar lo, daily photos aati hain!";
    if (msg.includes("number") || msg.includes("whatsapp") || msg.includes("call") || msg.includes("contact"))
      return "💬 WhatsApp: 03411699901 - Wahan message karo, main khud reply kar dunga!";
    if (msg.includes("kahan") || msg.includes("kaha") || msg.includes("se ho") || msg.includes("location"))
      return "📍 Main Pakistan se hun, Azad Kashmir ka rehne wala hun. Proud Pakistani! 🇵🇰";
    if (msg.includes("shukriya") || msg.includes("thanks") || msg.includes("acha"))
      return "Shukriya yar! ❤️ Aapka pyar hi meri taqat hai. Pakistan Zindabad!";
    if (msg.includes("price") || msg.includes("paisa") || msg.includes("fees"))
      return "Ye website bilkul FREE hai yar! Bas pyar do, follow karo 😍";
    if (msg.includes("bye") || msg.includes("allah hafiz"))
      return "Allah Hafiz! 🤲 Phir zaroor aana. Pakistan Zindabad! 🇵🇰";
    return "Samajh gaya yar! 🤖 Main AI Operator hun. Aap 'Mission', 'Kashmir', 'Photo', ya 'Follow' likh kar bhejo, main sab bata dunga!";
  },

  // 3. CHAT BOLNA
  say(text) {
    let box = document.getElementById('chatMsgs');
    if (!box) return;
    let d = document.createElement('div');
    d.className = 'msg ai';
    d.innerText = text;
    box.appendChild(d);
    box.scrollTop = box.scrollHeight;
  },

  // 4. USER KA MESSAGE LENA
  receive(userMsg) {
    let box = document.getElementById('chatMsgs');
    let d = document.createElement('div');
    d.className = 'msg me';
    d.innerText = userMsg;
    box.appendChild(d);
    box.scrollTop = box.scrollHeight;
    // 1 sec baad AI khud jawab dega - AUTOMATIC
    setTimeout(() => {
      this.say(this.brain(userMsg));
    }, 800);
  },

  // 5. AUTO POSTING - Har 1 ghante baad naya status
  autoPoster() {
    let posts = [
      "🇵🇰 Pakistan Zindabad! Duty par hun, duaon me yaad rakhna!",
      "📸 Nayi photo Gallery me aa gayi hai, dekh lo!",
      "🎯 Duty • Honour • Pakistan - Aaj ka mission complete!",
      "🏔️ Kashmir meri jaan hai! Proud to be Pakistani!",
      "❤️ Aapke pyar ka shukriya! 250K+ Followers ho gaye!"
    ];
    let i = 0;
    setInterval(() => {
      if (!this.config.autoPost) return;
      console.log("AUTO POST: " + posts[i]);
      this.showToast("🤖 AI Auto Post: " + posts[i]);
      i = (i + 1) % posts.length;
    }, 3600000); // 1 ghanta
  },

  // 6. TOAST - Neeche chota message
  showToast(m) {
    let t = document.getElementById('toast');
    if (!t) return;
    t.innerText = m;
    t.style.display = 'block';
    setTimeout(() => t.style.display = 'none', 3000);
  },

  // 7. START - Software ON karo
  start() {
    console.log("🤖 Ejaz AI Operator STARTED - 24/7 Online");
    if (this.config.autoWelcome) this.welcome();
    this.autoPoster();
    // Live counter khud badhega
    setInterval(() => {
      let el = document.getElementById('liveCount');
      if (el) el.innerText = (12.4 + Math.random()).toFixed(1) + 'K';
    }, 3000);
  }
};

// Website khulte hi Operator ON
window.addEventListener('load', () => {
  EjazOperator.start();
});
