
<!DOCTYPE html>
<html>
<head>
    <title>Student Registration Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eaf2f8;
        }

        .container {
            width: 350px;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px gray;
        }

        h2 {
            text-align: center;
            color: blue;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 10px;
            background-color: blue;
            color: white;
            border: none;
            cursor: pointer;
        }

        button:hover {
            background-color: darkblue;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Student Registration</h2>

    <form method="post" action="register.php">

        <input type="text" name="name"
        placeholder="Enter Full Name" required>

        <input type="email" name="email"
        placeholder="Enter Email Address"
        required>

        <input type="password" name="password"
        placeholder="Enter Password"
        minlength="8" required>

        <input type="tel" name="mobile"
        placeholder="Enter Mobile Number"
        pattern="[0-9]{10}"
        title="Enter 10 digit mobile number"
        required>

        <input type="date" name="dob"
        required>

        <select name="course" required>
            <option value="">Select Course</option>
            <option>B.Tech</option>
            <option>BCA</option>
            <option>BBA</option>
            <option>MCA</option>
        </select>

        <button type="submit">
            Register
        </button>

    </form>
</div>

</body>
</html>
