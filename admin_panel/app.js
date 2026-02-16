// ============================================================
// Koreys Tili - Admin Panel
// Firebase Web SDK v9 (modular)
// ============================================================

import { initializeApp } from "https://www.gstatic.com/firebasejs/10.12.0/firebase-app.js";
import {
  getAuth,
  signInWithPopup,
  GoogleAuthProvider,
  signOut,
  onAuthStateChanged,
} from "https://www.gstatic.com/firebasejs/10.12.0/firebase-auth.js";
import {
  getFirestore,
  collection,
  doc,
  getDoc,
  getDocs,
  updateDoc,
  deleteDoc,
  query,
  orderBy,
  limit,
  where,
  getCountFromServer,
  addDoc,
  setDoc,
  serverTimestamp,
} from "https://www.gstatic.com/firebasejs/10.12.0/firebase-firestore.js";

// ==========================================
// FIREBASE CONFIG — Firebase Console dan oling
// Project Settings > General > Web App
// ==========================================
const firebaseConfig = {
  apiKey: "AIzaSyBEawqkFcteYlb4VCM0Wz3S2SlmstXLzaE",
  authDomain: "koreystilli.firebaseapp.com",
  projectId: "koreystilli",
  storageBucket: "koreystilli.firebasestorage.app",
  messagingSenderId: "728795681354",
  appId: "1:728795681354:web:f4b8c3e48504df7c920cb3",
};

const app = initializeApp(firebaseConfig);
const auth = getAuth(app);
const db = getFirestore(app);
const usersRef = collection(db, "users");

// ============ HELPERS ============

const levelNames = ["", "Boshlang'ich", "Boshlang'ich+", "O'rta", "Ilg'or", "Usta"];

function getLevel(xp) {
  if (xp >= 2000) return 5;
  if (xp >= 1200) return 4;
  if (xp >= 600) return 3;
  if (xp >= 250) return 2;
  return 1;
}

function showScreen(id) {
  document.querySelectorAll(".screen").forEach((s) => s.classList.remove("active"));
  document.getElementById(id).classList.add("active");
}

function showToast(msg, type = "") {
  const toast = document.getElementById("toast");
  toast.textContent = msg;
  toast.className = "toast show " + type;
  setTimeout(() => (toast.className = "toast"), 3000);
}

function getInitials(name) {
  if (!name) return "?";
  const parts = name.trim().split(" ");
  return parts.length >= 2
    ? (parts[0][0] + parts[1][0]).toUpperCase()
    : name[0].toUpperCase();
}

// ============ AUTH ============

document.getElementById("google-login-btn").onclick = async () => {
  try {
    const provider = new GoogleAuthProvider();
    await signInWithPopup(auth, provider);
  } catch (e) {
    showToast("Kirish xatosi: " + e.message, "error");
  }
};

document.getElementById("logout-btn").onclick = async () => {
  await signOut(auth);
  showScreen("login-screen");
};

onAuthStateChanged(auth, async (user) => {
  if (user) {
    const isAdmin = await checkAdmin(user.uid);
    if (isAdmin) {
      showScreen("main-screen");
      document.getElementById("admin-name").textContent = user.displayName || "Admin";
      loadDashboard();
    }
  } else {
    showScreen("login-screen");
  }
});

async function checkAdmin(uid) {
  try {
    const userDoc = await getDoc(doc(db, "users", uid));
    if (!userDoc.exists() || userDoc.data().role !== "admin") {
      showToast("Siz admin emassiz! Kirish rad etildi.", "error");
      await signOut(auth);
      return false;
    }
    return true;
  } catch (e) {
    showToast("Tekshirish xatosi: " + e.message, "error");
    await signOut(auth);
    return false;
  }
}

// ============ NAVIGATION ============

document.querySelectorAll(".nav-links li").forEach((li) => {
  li.onclick = () => {
    document.querySelectorAll(".nav-links li").forEach((l) => l.classList.remove("active"));
    document.querySelectorAll(".page").forEach((p) => p.classList.remove("active"));
    li.classList.add("active");
    const page = li.dataset.page;
    document.getElementById("page-" + page).classList.add("active");
    if (page === "dashboard") loadDashboard();
    if (page === "users") loadUsers();
    if (page === "leaderboard") loadLeaderboard();
    if (page === "lessons") loadLessons();
    if (page === "notifications") loadNotificationHistory();
    if (page === "settings") loadSettings();
  };
});

// ============ DASHBOARD ============

async function loadDashboard() {
  try {
    // Total users
    const totalSnap = await getCountFromServer(usersRef);
    document.getElementById("total-users").textContent = totalSnap.data().count;

    // Active today
    const today = new Date().toISOString().slice(0, 10);
    const activeQ = query(usersRef, where("lastActiveDate", "==", today));
    const activeSnap = await getCountFromServer(activeQ);
    document.getElementById("active-today").textContent = activeSnap.data().count;

    // Average XP
    const allSnap = await getDocs(query(usersRef, limit(500)));
    let totalXP = 0;
    allSnap.forEach((d) => (totalXP += d.data().totalXP || 0));
    const avg = allSnap.size > 0 ? Math.round(totalXP / allSnap.size) : 0;
    document.getElementById("avg-xp").textContent = avg;
  } catch (e) {
    showToast("Dashboard yuklash xatosi", "error");
  }
}
window.loadDashboard = loadDashboard;

// ============ USERS ============

async function loadUsers() {
  try {
    const snap = await getDocs(query(usersRef, orderBy("totalXP", "desc"), limit(100)));
    renderUsersTable(snap.docs);
  } catch (e) {
    showToast("Foydalanuvchilarni yuklash xatosi", "error");
  }
}

let searchTimeout;
document.getElementById("user-search").oninput = (e) => {
  clearTimeout(searchTimeout);
  searchTimeout = setTimeout(async () => {
    const val = e.target.value.trim().toLowerCase();
    if (!val) return loadUsers();
    try {
      const snap = await getDocs(query(usersRef, orderBy("email"), limit(100)));
      const filtered = snap.docs.filter((d) => {
        const data = d.data();
        return (
          (data.email || "").toLowerCase().includes(val) ||
          (data.displayName || "").toLowerCase().includes(val)
        );
      });
      renderUsersTable(filtered);
    } catch (e) {
      showToast("Qidirish xatosi", "error");
    }
  }, 400);
};

function renderUsersTable(docs) {
  const tbody = document.getElementById("users-tbody");
  tbody.innerHTML = "";

  if (docs.length === 0) {
    tbody.innerHTML = '<tr><td colspan="8" style="text-align:center;padding:40px;color:#999">Foydalanuvchilar topilmadi</td></tr>';
    return;
  }

  docs.forEach((d) => {
    const u = d.data();
    const level = getLevel(u.totalXP || 0);
    const tr = document.createElement("tr");

    const avatarHtml = u.photoUrl
      ? `<img src="${u.photoUrl}" alt="">`
      : getInitials(u.displayName);

    tr.innerHTML = `
      <td>
        <div class="user-cell">
          <div class="user-avatar">${avatarHtml}</div>
          <span>${u.displayName || "-"}</span>
        </div>
      </td>
      <td>${u.email || "-"}</td>
      <td><strong>${u.totalXP || 0}</strong></td>
      <td><span class="level-badge level-${level}">${levelNames[level]}</span></td>
      <td>${u.hearts ?? 5}</td>
      <td>${u.streak || 0} kun</td>
      <td>
        ${u.role === "admin" ? '<span class="badge badge-admin">Admin</span>' : ""}
        ${u.isBanned ? '<span class="badge badge-banned">Bloklangan</span>' : '<span class="badge badge-active">Faol</span>'}
      </td>
      <td>
        <div class="actions-cell">
          <button class="btn btn-primary btn-sm" data-action="edit" data-uid="${d.id}">Tahrirlash</button>
          <button class="btn ${u.isBanned ? "btn-success" : "btn-danger"} btn-sm" data-action="ban" data-uid="${d.id}" data-banned="${!u.isBanned}">${u.isBanned ? "Tiklash" : "Bloklash"}</button>
          <button class="btn btn-warn btn-sm" data-action="reset" data-uid="${d.id}">Reset</button>
          <button class="btn btn-sm" style="background:#9C27B0;color:white" data-action="unlock" data-uid="${d.id}">Darslar</button>
        </div>
      </td>
    `;
    tbody.appendChild(tr);
  });

  // Event delegation
  tbody.onclick = (e) => {
    const btn = e.target.closest("[data-action]");
    if (!btn) return;
    const action = btn.dataset.action;
    const uid = btn.dataset.uid;
    if (action === "edit") editUser(uid);
    else if (action === "ban") toggleBan(uid, btn.dataset.banned === "true");
    else if (action === "reset") resetUser(uid);
    else if (action === "unlock") showUnlockModal(uid);
  };
}

// ============ USER ACTIONS ============

async function editUser(uid) {
  try {
    const snap = await getDoc(doc(db, "users", uid));
    const u = snap.data();
    document.getElementById("edit-uid").value = uid;
    document.getElementById("edit-xp").value = u.totalXP || 0;
    document.getElementById("edit-hearts").value = u.hearts ?? 5;
    document.getElementById("edit-streak").value = u.streak || 0;
    document.getElementById("edit-role").value = u.role || "user";
    document.getElementById("edit-modal").classList.add("active");
  } catch (e) {
    showToast("Foydalanuvchini yuklash xatosi", "error");
  }
}

document.getElementById("save-edit-btn").onclick = async () => {
  const uid = document.getElementById("edit-uid").value;
  try {
    await updateDoc(doc(db, "users", uid), {
      totalXP: parseInt(document.getElementById("edit-xp").value) || 0,
      hearts: parseInt(document.getElementById("edit-hearts").value) || 0,
      streak: parseInt(document.getElementById("edit-streak").value) || 0,
      role: document.getElementById("edit-role").value,
    });
    document.getElementById("edit-modal").classList.remove("active");
    showToast("Saqlandi!", "success");
    loadUsers();
  } catch (e) {
    showToast("Saqlash xatosi: " + e.message, "error");
  }
};

document.getElementById("cancel-edit-btn").onclick = () => {
  document.getElementById("edit-modal").classList.remove("active");
};

// Close modal on backdrop click
document.getElementById("edit-modal").onclick = (e) => {
  if (e.target === e.currentTarget) {
    e.currentTarget.classList.remove("active");
  }
};

async function toggleBan(uid, ban) {
  const msg = ban ? "Bloklashni tasdiqlaysizmi?" : "Blokdan chiqarishni tasdiqlaysizmi?";
  if (!confirm(msg)) return;
  try {
    await updateDoc(doc(db, "users", uid), { isBanned: ban });
    showToast(ban ? "Foydalanuvchi bloklandi" : "Blok olib tashlandi", "success");
    loadUsers();
  } catch (e) {
    showToast("Xatolik: " + e.message, "error");
  }
}

async function resetUser(uid) {
  if (!confirm("Progressni tozalashni tasdiqlaysizmi? Bu qaytarib bo'lmaydi!")) return;
  try {
    await updateDoc(doc(db, "users", uid), {
      totalXP: 0,
      streak: 0,
      hearts: 5,
      completedLessons: [],
    });
    showToast("Progress tozalandi", "success");
    loadUsers();
  } catch (e) {
    showToast("Xatolik: " + e.message, "error");
  }
}

// ============ UNLOCK LESSONS ============

function showUnlockModal(uid) {
  document.getElementById("unlock-uid").value = uid;
  document.getElementById("unlock-upto").value = "0";
  document.getElementById("unlock-custom").value = "";
  document.getElementById("unlock-modal").classList.add("active");
}

document.getElementById("save-unlock-btn").onclick = async () => {
  const uid = document.getElementById("unlock-uid").value;
  const customVal = document.getElementById("unlock-custom").value.trim();
  const selectVal = parseInt(document.getElementById("unlock-upto").value);

  const upTo = customVal ? parseInt(customVal) : selectVal;

  if (isNaN(upTo) || upTo < 0 || upTo > 100) {
    showToast("0 dan 100 gacha raqam kiriting!", "error");
    return;
  }

  try {
    // completedLessons massivini yaratish: [1, 2, 3, ..., upTo]
    const completedLessons = [];
    for (let i = 1; i <= upTo; i++) {
      completedLessons.push(i);
    }

    await updateDoc(doc(db, "users", uid), { completedLessons });
    document.getElementById("unlock-modal").classList.remove("active");
    showToast(`${upTo} ta dars ochildi!`, "success");
    loadUsers();
  } catch (e) {
    showToast("Xatolik: " + e.message, "error");
  }
};

document.getElementById("cancel-unlock-btn").onclick = () => {
  document.getElementById("unlock-modal").classList.remove("active");
};

document.getElementById("unlock-modal").onclick = (e) => {
  if (e.target === e.currentTarget) {
    e.currentTarget.classList.remove("active");
  }
};

// ============ LEADERBOARD ============

async function loadLeaderboard() {
  try {
    const snap = await getDocs(query(usersRef, orderBy("totalXP", "desc"), limit(50)));
    const tbody = document.getElementById("leaderboard-tbody");
    tbody.innerHTML = "";

    let rank = 1;
    snap.forEach((d) => {
      const u = d.data();
      const level = getLevel(u.totalXP || 0);
      const completedCount = (u.completedLessons || []).length;
      const tr = document.createElement("tr");

      let rankClass = "";
      if (rank === 1) rankClass = "rank-gold";
      else if (rank === 2) rankClass = "rank-silver";
      else if (rank === 3) rankClass = "rank-bronze";

      const avatarHtml = u.photoUrl
        ? `<img src="${u.photoUrl}" alt="">`
        : getInitials(u.displayName);

      tr.innerHTML = `
        <td><span class="${rankClass}">#${rank}</span></td>
        <td>
          <div class="user-cell">
            <div class="user-avatar">${avatarHtml}</div>
            <span>${u.displayName || "-"}</span>
          </div>
        </td>
        <td><strong>${u.totalXP || 0}</strong></td>
        <td><span class="level-badge level-${level}">${levelNames[level]}</span></td>
        <td>${completedCount} / 30</td>
        <td>${u.streak || 0} kun</td>
      `;
      tbody.appendChild(tr);
      rank++;
    });
  } catch (e) {
    showToast("Reyting yuklash xatosi", "error");
  }
}

// ============ NOTIFICATIONS ============

// Show/hide store URL field based on notification type
document.getElementById("notif-type").onchange = (e) => {
  document.getElementById("store-url-group").style.display =
    e.target.value === "app_update" ? "block" : "none";
};

document.getElementById("send-notif-btn").onclick = async () => {
  const title = document.getElementById("notif-title").value.trim();
  const body = document.getElementById("notif-body").value.trim();
  const topic = document.getElementById("notif-topic").value;
  const type = document.getElementById("notif-type").value;
  const storeUrl = document.getElementById("notif-store-url").value.trim();

  if (!title || !body) {
    showToast("Sarlavha va matnni kiriting!", "error");
    return;
  }

  try {
    const notifData = {
      title,
      body,
      topic,
      type,
      createdAt: serverTimestamp(),
    };

    if (type === "app_update" && storeUrl) {
      notifData.storeUrl = storeUrl;
    }

    await addDoc(collection(db, "notifications"), notifData);
    showToast("Bildirishnoma yuborildi!", "success");
    document.getElementById("notif-title").value = "";
    document.getElementById("notif-body").value = "";
    loadNotificationHistory();
  } catch (e) {
    showToast("Yuborish xatosi: " + e.message, "error");
  }
};

// Load notification history
async function loadNotificationHistory() {
  try {
    const snap = await getDocs(query(collection(db, "notifications"), orderBy("createdAt", "desc"), limit(20)));
    const list = document.getElementById("notif-history");
    if (!list) return;
    list.innerHTML = "";

    if (snap.empty) {
      list.innerHTML = '<p style="color:#999;text-align:center;padding:20px">Hali bildirishnoma yuborilmagan</p>';
      return;
    }

    snap.forEach((d) => {
      const n = d.data();
      const date = n.createdAt ? new Date(n.createdAt.seconds * 1000).toLocaleString("uz") : "";
      const div = document.createElement("div");
      div.className = "notif-item";
      div.innerHTML = `
        <div class="notif-item-header">
          <strong>${n.title}</strong>
          <div style="display:flex;align-items:center;gap:8px">
            <span class="notif-date">${date}</span>
            <button class="btn btn-danger btn-sm" data-delete-notif="${d.id}" style="padding:4px 8px;font-size:12px">
              <span class="material-icons" style="font-size:14px">delete</span>
            </button>
          </div>
        </div>
        <p>${n.body}</p>
        <div class="notif-meta">
          <span class="badge badge-active">${n.topic === "all_users" ? "Barchaga" : "Yangilanishlar"}</span>
          ${n.type === "app_update" ? '<span class="badge badge-admin">Yangilanish</span>' : ""}
        </div>
      `;
      list.appendChild(div);
    });

    // Delete notification event delegation
    list.onclick = async (e) => {
      const btn = e.target.closest("[data-delete-notif]");
      if (!btn) return;
      const notifId = btn.dataset.deleteNotif;
      if (!confirm("Bu bildirishnomani o'chirishni tasdiqlaysizmi?")) return;
      try {
        await deleteDoc(doc(db, "notifications", notifId));
        showToast("Bildirishnoma o'chirildi", "success");
        loadNotificationHistory();
      } catch (err) {
        showToast("O'chirish xatosi: " + err.message, "error");
      }
    };
  } catch (e) {
    console.error("Notification history error:", e);
  }
}

// ============ LESSONS ============

const lessonsRef = collection(db, "lessons");

async function loadLessons() {
  try {
    const snap = await getDocs(query(lessonsRef, orderBy("id")));
    const list = document.getElementById("lessons-list");
    list.innerHTML = "";

    if (snap.empty) {
      list.innerHTML = '<p style="color:#999;text-align:center;padding:40px">Hali dars qo\'shilmagan. "Yangi dars" tugmasini bosing.</p>';
      return;
    }

    snap.forEach((d) => {
      const l = d.data();
      const cardsCount = (l.teachingCards || []).length;
      const exCount = (l.exercises || []).length;
      const published = l.isPublished !== false;

      const div = document.createElement("div");
      div.className = "lesson-card";
      div.innerHTML = `
        <div class="lesson-card-icon">
          <span class="material-icons">${l.icon || "school"}</span>
        </div>
        <div class="lesson-card-info">
          <h4>#${l.id} — ${l.title || "Nomsiz"}</h4>
          <p>${l.subtitle || ""} &nbsp;|&nbsp; ${cardsCount} karta, ${exCount} mashq</p>
        </div>
        <div class="lesson-card-meta">
          <span class="badge ${published ? "badge-active" : "badge-banned"}">${published ? "Chop etilgan" : "Qoralama"}</span>
        </div>
        <div class="lesson-card-actions">
          <button class="btn btn-primary btn-sm" data-lesson-action="edit" data-doc-id="${d.id}">Tahrirlash</button>
          <button class="btn btn-danger btn-sm" data-lesson-action="delete" data-doc-id="${d.id}">O'chirish</button>
        </div>
      `;
      list.appendChild(div);
    });

    // Event delegation for lesson cards
    list.onclick = (e) => {
      const btn = e.target.closest("[data-lesson-action]");
      if (!btn) return;
      const action = btn.dataset.lessonAction;
      const docId = btn.dataset.docId;
      if (action === "edit") openLessonModal(docId);
      else if (action === "delete") deleteLesson(docId);
    };
  } catch (e) {
    showToast("Darslarni yuklash xatosi: " + e.message, "error");
  }
}

// ============ LESSON MODAL ============

let teachingCardIndex = 0;
let exerciseIndex = 0;

document.getElementById("add-lesson-btn").onclick = () => openLessonModal(null);

document.getElementById("cancel-lesson-btn").onclick = () => {
  document.getElementById("lesson-modal").classList.remove("active");
};

document.getElementById("lesson-modal").onclick = (e) => {
  if (e.target === e.currentTarget) e.currentTarget.classList.remove("active");
};

function openLessonModal(docId) {
  teachingCardIndex = 0;
  exerciseIndex = 0;
  document.getElementById("teaching-cards-container").innerHTML = "";
  document.getElementById("exercises-container").innerHTML = "";
  document.getElementById("lesson-edit-id").value = docId || "";

  if (docId) {
    document.getElementById("lesson-modal-title").textContent = "Darsni tahrirlash";
    loadLessonForEdit(docId);
  } else {
    document.getElementById("lesson-modal-title").textContent = "Yangi dars";
    document.getElementById("lesson-id").value = "";
    document.getElementById("lesson-title").value = "";
    document.getElementById("lesson-subtitle").value = "";
    document.getElementById("lesson-icon").value = "school";
    document.getElementById("lesson-published").value = "true";
    // Bo'sh 1 ta karta va 1 ta mashq qo'shish
    addTeachingCard();
    addExercise();
  }

  document.getElementById("lesson-modal").classList.add("active");
}

async function loadLessonForEdit(docId) {
  try {
    const snap = await getDoc(doc(db, "lessons", docId));
    const l = snap.data();
    document.getElementById("lesson-id").value = l.id || "";
    document.getElementById("lesson-title").value = l.title || "";
    document.getElementById("lesson-subtitle").value = l.subtitle || "";
    document.getElementById("lesson-icon").value = l.icon || "school";
    document.getElementById("lesson-published").value = l.isPublished !== false ? "true" : "false";

    // Teaching cards
    (l.teachingCards || []).forEach((card) => addTeachingCard(card));
    // Exercises
    (l.exercises || []).forEach((ex) => addExercise(ex));
  } catch (e) {
    showToast("Darsni yuklash xatosi", "error");
  }
}

// ============ TEACHING CARDS ============

document.getElementById("add-card-btn").onclick = () => addTeachingCard();

function addTeachingCard(data = null) {
  const container = document.getElementById("teaching-cards-container");
  const idx = teachingCardIndex++;
  const div = document.createElement("div");
  div.className = "sub-card";
  div.dataset.cardIdx = idx;
  div.innerHTML = `
    <button type="button" class="sub-card-remove" data-remove-card="${idx}">
      <span class="material-icons">close</span>
    </button>
    <div class="sub-card-grid">
      <div class="form-group">
        <label>Sarlavha</label>
        <input type="text" class="form-input card-title" value="${esc(data?.title)}" placeholder="Masalan: ㅏ">
      </div>
      <div class="form-group">
        <label>Koreys matni</label>
        <input type="text" class="form-input card-korean" value="${esc(data?.korean)}" placeholder="Masalan: ㅏ">
      </div>
    </div>
    <div class="sub-card-grid">
      <div class="form-group">
        <label>O'zbekcha tarjima</label>
        <input type="text" class="form-input card-uzbek" value="${esc(data?.uzbek)}" placeholder="Masalan: a (ochiq a)">
      </div>
      <div class="form-group">
        <label>Romanizatsiya</label>
        <input type="text" class="form-input card-roman" value="${esc(data?.romanization)}" placeholder="Masalan: a">
      </div>
    </div>
    <div class="form-group">
      <label>Tushuntirish</label>
      <input type="text" class="form-input card-explain" value="${esc(data?.explanation)}" placeholder="Qo'shimcha tushuntirish...">
    </div>
  `;
  container.appendChild(div);

  div.querySelector(`[data-remove-card="${idx}"]`).onclick = () => div.remove();
}

// ============ EXERCISES ============

document.getElementById("add-exercise-btn").onclick = () => addExercise();

function addExercise(data = null) {
  const container = document.getElementById("exercises-container");
  const idx = exerciseIndex++;
  const div = document.createElement("div");
  div.className = "sub-card";
  div.dataset.exIdx = idx;

  const typeVal = data?.type || "multipleChoice";
  div.innerHTML = `
    <button type="button" class="sub-card-remove" data-remove-ex="${idx}">
      <span class="material-icons">close</span>
    </button>
    <div class="sub-card-grid">
      <div class="form-group">
        <label>Tur</label>
        <select class="form-input ex-type">
          <option value="multipleChoice" ${typeVal === "multipleChoice" ? "selected" : ""}>Ko'p tanlovli</option>
          <option value="koreanToUzbek" ${typeVal === "koreanToUzbek" ? "selected" : ""}>Koreys → O'zbek</option>
          <option value="uzbekToKorean" ${typeVal === "uzbekToKorean" ? "selected" : ""}>O'zbek → Koreys</option>
        </select>
      </div>
      <div class="form-group">
        <label>To'g'ri javob</label>
        <input type="text" class="form-input ex-answer" value="${esc(data?.correctAnswer)}" placeholder="To'g'ri javob">
      </div>
    </div>
    <div class="form-group">
      <label>Savol</label>
      <input type="text" class="form-input ex-question" value="${esc(data?.question)}" placeholder="Masalan: 'ㅏ' harfining talaffuzi qanday?">
    </div>
    <div class="form-group">
      <label>Variantlar (vergul bilan ajrating, 4 ta)</label>
      <input type="text" class="form-input ex-options" value="${esc((data?.options || []).join(", "))}" placeholder="a, ya, eo, o">
    </div>
  `;
  container.appendChild(div);

  div.querySelector(`[data-remove-ex="${idx}"]`).onclick = () => div.remove();
}

// ============ SAVE LESSON ============

document.getElementById("save-lesson-btn").onclick = async () => {
  const lessonId = parseInt(document.getElementById("lesson-id").value);
  const title = document.getElementById("lesson-title").value.trim();
  const subtitle = document.getElementById("lesson-subtitle").value.trim();
  const icon = document.getElementById("lesson-icon").value;
  const isPublished = document.getElementById("lesson-published").value === "true";
  const editDocId = document.getElementById("lesson-edit-id").value;

  if (!lessonId || !title) {
    showToast("Dars raqami va sarlavhani kiriting!", "error");
    return;
  }

  // Collect teaching cards
  const teachingCards = [];
  document.querySelectorAll("#teaching-cards-container .sub-card").forEach((card) => {
    const t = card.querySelector(".card-title").value.trim();
    const k = card.querySelector(".card-korean").value.trim();
    const u = card.querySelector(".card-uzbek").value.trim();
    const r = card.querySelector(".card-roman").value.trim();
    const e = card.querySelector(".card-explain").value.trim();
    if (k || t) {
      teachingCards.push({ title: t, korean: k, uzbek: u, romanization: r || null, explanation: e || null });
    }
  });

  // Collect exercises
  const exercises = [];
  document.querySelectorAll("#exercises-container .sub-card").forEach((ex) => {
    const type = ex.querySelector(".ex-type").value;
    const question = ex.querySelector(".ex-question").value.trim();
    const correctAnswer = ex.querySelector(".ex-answer").value.trim();
    const optionsStr = ex.querySelector(".ex-options").value.trim();
    const options = optionsStr.split(",").map((o) => o.trim()).filter(Boolean);
    if (question && correctAnswer && options.length >= 2) {
      exercises.push({ type, question, correctAnswer, options });
    }
  });

  if (teachingCards.length === 0) {
    showToast("Kamida 1 ta o'rgatish kartasi kerak!", "error");
    return;
  }

  if (exercises.length === 0) {
    showToast("Kamida 1 ta mashq kerak!", "error");
    return;
  }

  const lessonData = {
    id: lessonId,
    title,
    subtitle,
    icon,
    isPublished,
    teachingCards,
    exercises,
    updatedAt: serverTimestamp(),
  };

  try {
    if (editDocId) {
      await updateDoc(doc(db, "lessons", editDocId), lessonData);
      showToast("Dars yangilandi!", "success");
    } else {
      lessonData.createdAt = serverTimestamp();
      await setDoc(doc(db, "lessons", String(lessonId)), lessonData);
      showToast("Dars qo'shildi!", "success");
    }
    document.getElementById("lesson-modal").classList.remove("active");
    loadLessons();
  } catch (e) {
    showToast("Saqlash xatosi: " + e.message, "error");
  }
};

async function deleteLesson(docId) {
  if (!confirm("Bu darsni o'chirishni tasdiqlaysizmi?")) return;
  try {
    await deleteDoc(doc(db, "lessons", docId));
    showToast("Dars o'chirildi", "success");
    loadLessons();
  } catch (e) {
    showToast("O'chirish xatosi: " + e.message, "error");
  }
}

// ============ SETTINGS ============

async function loadSettings() {
  try {
    const snap = await getDoc(doc(db, "settings", "channels"));
    if (snap.exists()) {
      const data = snap.data();
      document.getElementById("settings-telegram").value = data.telegramUrl || "";
      document.getElementById("settings-youtube").value = data.youtubeUrl || "";
    }
    const psSnap = await getDoc(doc(db, "settings", "playstore"));
    if (psSnap.exists()) {
      document.getElementById("settings-playstore").value = psSnap.data().playStoreUrl || "";
    }
  } catch (e) {
    showToast("Sozlamalarni yuklash xatosi", "error");
  }
}

document.getElementById("save-settings-btn").onclick = async () => {
  const telegramUrl = document.getElementById("settings-telegram").value.trim();
  const youtubeUrl = document.getElementById("settings-youtube").value.trim();

  try {
    await setDoc(doc(db, "settings", "channels"), {
      telegramUrl,
      youtubeUrl,
      updatedAt: serverTimestamp(),
    });
    showToast("Sozlamalar saqlandi!", "success");
  } catch (e) {
    showToast("Saqlash xatosi: " + e.message, "error");
  }
};

document.getElementById("save-playstore-btn").onclick = async () => {
  const playStoreUrl = document.getElementById("settings-playstore").value.trim();

  try {
    await setDoc(doc(db, "settings", "playstore"), {
      playStoreUrl,
      updatedAt: serverTimestamp(),
    });
    showToast("Play Store havola saqlandi!", "success");
  } catch (e) {
    showToast("Saqlash xatosi: " + e.message, "error");
  }
};

// Escape HTML helper
function esc(val) {
  if (!val) return "";
  return String(val).replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}
