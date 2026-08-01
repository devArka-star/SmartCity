const ratingButtons = document.querySelectorAll(".rating-button");
const messageInput = document.getElementById("message");
const sendFeedbackButton = document.querySelector(".send-feedback");
const continueButton = document.querySelector(".continue");

ratingButtons.forEach(button => {
    button.addEventListener("click", () => {
        ratingButtons.forEach(b => b.classList.remove("selected"));
        button.classList.add("selected");
    });
});

sendFeedbackButton.addEventListener("click", () => {
    // Send feedback to the server
    const selectedRating = document.querySelector(".rating-button.selected").dataset.rating;
    const message = messageInput.value;
});
//     Send this data to your server using AJAX or other methods
    