<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
      body{
        background-color: rgb(255, 207, 219);
      }
      /* h1{
      width: 280px;
      padding: 20px;
      border: 2px solid #000;
      border-radius: 6px;
      font-family: Arial, sans-serif;
      background-color: #ffffff;
      } */
      .label{
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      }
      .labelbox{
        background: white;
        border-radius: 20px;
        padding: 40px;
        width: 100%;
        max-width: 400px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        text-align: center;
        background-color:rgb(210, 255, 239);
      }
      
    </style>
</head>
<body>
    <div class= "label">
    <div class="labelbox">
    <h1>HALAMAN LOGIN</h1>
    
   
    <form action="proses-login.php" method="POST">
      <div>
        <label for=""> Username:</label> <br>
        <input type="text" name="username" require/>
      </div>

      <div>
      <label for="">Password:</label> <br>
        <input type="password" name="password" require/>
      </div>
      <br>
      <button type= "submit" name= "login">MASUK</button>
    </form>
</div>
</div>
</body>
</html>