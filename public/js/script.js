
const welcomeBtn = document.getElementById("welcomeBtn");

if (welcomeBtn) {
    welcomeBtn.addEventListener("click", function () {
        document.getElementById("message").innerText =
            "Welcome! Your Node.js application is working.";
    });
}

