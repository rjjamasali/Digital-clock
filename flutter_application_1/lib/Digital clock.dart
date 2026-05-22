<!DOCTYPE html>
<html>
<head>
    <title>Digital Clock</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: black;
            font-family: Arial, sans-serif;
        }

        #clock {
            color: #00ffcc;
            font-size: 70px;
            border: 3px solid #00ffcc;
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0 0 20px #00ffcc;
        }
    </style>
</head>

<body>

    <div id="clock">00:00:00</div>

    <script>
        function showTime() {
            const date = new Date();

            let hours = date.getHours();
            let minutes = date.getMinutes();
            let seconds = date.getSeconds();

            hours = hours < 10 ? "0" + hours : hours;
            minutes = minutes < 10 ? "0" + minutes : minutes;
            seconds = seconds < 10 ? "0" + seconds : seconds;

            const time = hours + ":" + minutes + ":" + seconds;

            document.getElementById("clock").innerHTML = time;
        }

        setInterval(showTime, 1000);

        showTime();
    </script>

</body>
</html>