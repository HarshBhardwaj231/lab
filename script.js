// ---------- CONTACT FORM ----------
const contactForm = document.getElementById("contactForm");

contactForm.addEventListener("submit", function (event) {
  event.preventDefault();

  const name = document.getElementById("name").value.trim();
  const email = document.getElementById("email").value.trim();
  const message = document.getElementById("message").value.trim();

  if (!name || !email || !message) {
    alert("Please fill in all fields.");
    return;
  }

  const subject = encodeURIComponent("Portfolio Contact from " + name);
  const body = encodeURIComponent(
    "Name: " + name + "\nEmail: " + email + "\n\nMessage: " + message,
  );

  window.location.href =
    "mailto:YOUR_EMAIL@gmail.com?subject=" + subject + "&body=" + body;
});

// ---------- FRIEND DETAILS FORM ----------
const friendForm = document.getElementById("friendForm");
const friendList = document.getElementById("friendList");

friendForm.addEventListener("submit", function (e) {
  e.preventDefault();
  const name = document.getElementById("fname").value.trim();
  const email = document.getElementById("femail").value.trim();
  const phone = document.getElementById("fphone").value.trim();
  const hobby = document.getElementById("fhobby").value.trim();
  if (!name || !email || !phone) {
    alert("Name, email and phone are required.");
    return;
  }
  if (!/^\d{10}$/.test(phone)) {
    alert("Phone must be 10 digits.");
    return;
  }
  const li = document.createElement("li");
  li.textContent = name + " | " + email + " | " + phone + " | " + hobby;
  li.addEventListener("click", () => li.remove());
  li.addEventListener("mouseover", () => (li.style.color = "blue"));
  li.addEventListener("mouseout", () => (li.style.color = ""));
  friendList.appendChild(li);
  friendForm.reset();
});

document
  .getElementById("fname")
  .addEventListener("focus", (e) => (e.target.style.background = "#ffffe0"));
document
  .getElementById("fname")
  .addEventListener("blur", (e) => (e.target.style.background = ""));
