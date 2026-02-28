function toggle(btn) {
    if (btn.innerText === "OFF") {
        btn.innerText = "ON";
        btn.classList.add("on");
    } else {
        btn.innerText = "OFF";
        btn.classList.remove("on");
    }
}

function showRoom(roomId) {
    let rooms = document.querySelectorAll(".room");
    rooms.forEach(room => room.style.display = "none");
    document.getElementById(roomId).style.display = "block";
}