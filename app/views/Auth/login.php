  <div class="container" style="max-width: 550px; margin-top:10%;">

<div class="box">    

  <div class="login">

    <div class="loginBx">
      <h3>
        <i class="fa-solid fa-right-to-bracket"></i>
          Login Page
        <i class="fa-solid fa-heart"></i>
      </h3>

      <form action="<?= BASE_URL;?>auth" method="POST">
          <input type="text" name="email" id="email" placeholder="Email/SN/ID" required>
          <input type="password" name="password" id="password" placeholder="Password" required>
          <input type="submit" value="Masuk" />
      </form>
      <div class="group">
        <a href="<?= BASE_URL ?>">Home</a>
      </div>
    </div>

  </div>
</div>
<?= Flash::renderFromSession()?>  
  </div>

