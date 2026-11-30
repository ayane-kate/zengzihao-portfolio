document.getElementById("copy").addEventListener("click", async () => {
    const text = document.getElementById("resume-text").textContent.trim();
    const button = document.getElementById("copy");
    try {
        await navigator.clipboard.writeText(text);
        button.textContent = "已复制";
        button.classList.add("done");
    } catch (error) {
        button.textContent = "请手动选择复制";
    }
    setTimeout(() => {
        button.textContent = "复制全文";
        button.classList.remove("done");
    }, 1800);
});
