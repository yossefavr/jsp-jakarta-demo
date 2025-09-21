<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Add Student</title>
  <style>
    body{font-family:system-ui,Segoe UI,Arial;padding:2rem;}
    label{display:block;margin:.5rem 0 .25rem}
    input{padding:.5rem;width:280px;max-width:100%}
    button{margin-top:1rem;padding:.5rem .9rem;border:1px solid #ccc;border-radius:8px;background:#fafafa}
  </style>
</head>
<body>
  <h1>Add Student</h1>
  <p><a href="students">Back to list</a></p>
  <form method="post" action="students">
    <label for="fullName">Full name</label>
    <input id="fullName" name="fullName" required>
    <label for="email">Email</label>
    <input id="email" name="email" type="email" required>
    <button type="submit">Save</button>
  </form>
</body>
</html>
