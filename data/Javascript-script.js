ibrahim adam
	
22:25 (0 minutes ago)
	
	
to me
async function loadClockData() {
    try {
        const response = await fetch(
            "https://YOUR-RENDER-ADDRESS.onrender.com/api/data"
        );

        const data = await response.json();

        document.getElementById("city").textContent =
            data.city + ", " + data.country;

        document.getElementById("date").textContent =
            data.date;

        document.getElementById("time").textContent =
            data.time;

    } catch (error) {
        console.log("Error loading data:", error);
    }
}

loadClockData();
setInterval(loadClockData, 1000);
