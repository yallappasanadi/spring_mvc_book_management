<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<form action="books/add">

<input type="text" name="title" placeholder="ENTER THE TITLE BOOK"><br><br>
<input type="text" name="author" placeholder="ENTER THE AUTHOR NAME"><br><br>
<input type="number" name="price" placeholder="ENTER THE PRICE"> <br> <br>

<button>SUBMIT</button>


</form>

</body>
</html> --%>











<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book — BookVault</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Lato:wght@300;400;500&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --ink:    #0d1117;
    --paper:  #faf7f2;
    --navy:   #14213d;
    --gold:   #c9a84c;
    --gold-lt:#e8d5a3;
    --muted:  #8a8070;
    --border: #d9d0be;
  }

  body {
    min-height: 100vh;
    background-color: var(--paper);
    background-image:
      radial-gradient(ellipse at 70% 10%, rgba(201,168,76,.12) 0%, transparent 60%),
      radial-gradient(ellipse at 10% 90%, rgba(20,33,61,.07) 0%, transparent 55%),
      url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23c9a84c' fill-opacity='0.04'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Lato', sans-serif;
    padding: 40px 16px;
  }

  .card {
    background: #fff;
    border: 1px solid var(--border);
    border-radius: 2px;
    width: 100%;
    max-width: 480px;
    box-shadow: 0 4px 6px rgba(13,17,23,.04), 0 20px 60px rgba(13,17,23,.10);
    overflow: hidden;
  }

  .card-header {
    background: var(--navy);
    padding: 36px 40px 32px;
    position: relative;
    overflow: hidden;
  }

  .card-header::before {
    content: '';
    position: absolute;
    top: -30px; right: -30px;
    width: 120px; height: 120px;
    border: 2px solid rgba(201,168,76,.25);
    border-radius: 50%;
  }
  .card-header::after {
    content: '';
    position: absolute;
    bottom: -50px; left: -20px;
    width: 160px; height: 160px;
    border: 1px solid rgba(201,168,76,.12);
    border-radius: 50%;
  }

  .card-header .icon {
    font-size: 28px;
    margin-bottom: 10px;
    display: block;
  }

  .card-header h1 {
    font-family: 'Playfair Display', serif;
    color: var(--gold-lt);
    font-size: 1.75rem;
    font-weight: 600;
    letter-spacing: .02em;
    position: relative;
    z-index: 1;
  }

  .card-header p {
    color: rgba(232,213,163,.55);
    font-size: .82rem;
    margin-top: 6px;
    font-weight: 300;
    letter-spacing: .06em;
    text-transform: uppercase;
    position: relative;
    z-index: 1;
  }

  .card-body {
    padding: 40px;
  }

  .field {
    margin-bottom: 24px;
  }

  .field label {
    display: block;
    font-size: .72rem;
    font-weight: 500;
    letter-spacing: .1em;
    text-transform: uppercase;
    color: var(--muted);
    margin-bottom: 8px;
  }

  .field input {
    width: 100%;
    padding: 13px 16px;
    border: 1.5px solid var(--border);
    border-radius: 2px;
    font-family: 'Lato', sans-serif;
    font-size: .95rem;
    color: var(--ink);
    background: var(--paper);
    transition: border-color .2s, box-shadow .2s, background .2s;
    outline: none;
    -webkit-appearance: none;
  }

  .field input:focus {
    border-color: var(--gold);
    background: #fff;
    box-shadow: 0 0 0 3px rgba(201,168,76,.12);
  }

  .field input::placeholder { color: #bbb5a8; }

  .divider {
    height: 1px;
    background: var(--border);
    margin: 32px 0;
  }

  .btn-submit {
    width: 100%;
    padding: 15px;
    background: var(--navy);
    color: var(--gold-lt);
    border: none;
    border-radius: 2px;
    font-family: 'Lato', sans-serif;
    font-size: .8rem;
    font-weight: 500;
    letter-spacing: .15em;
    text-transform: uppercase;
    cursor: pointer;
    transition: background .25s, transform .15s, box-shadow .25s;
    position: relative;
    overflow: hidden;
  }

  .btn-submit::after {
    content: '';
    position: absolute;
    inset: 0;
    background: linear-gradient(135deg, rgba(201,168,76,.15) 0%, transparent 60%);
    opacity: 0;
    transition: opacity .25s;
  }

  .btn-submit:hover {
    background: #1c2f54;
    box-shadow: 0 8px 24px rgba(20,33,61,.3);
    transform: translateY(-1px);
  }
  .btn-submit:hover::after { opacity: 1; }
  .btn-submit:active { transform: translateY(0); }

  .back-link {
    display: block;
    text-align: center;
    margin-top: 20px;
    font-size: .8rem;
    color: var(--muted);
    text-decoration: none;
    letter-spacing: .04em;
    transition: color .2s;
  }
  .back-link:hover { color: var(--gold); }
  .back-link span { margin-right: 4px; }
</style>
</head>
<body>

<div class="card">
  <div class="card-header">
    <span class="icon">📖</span>
    <h1>Add New Book</h1>
    <p>Expand the collection</p>
  </div>

  <div class="card-body">
    <form action="books/add">

      <div class="field">
        <label for="title">Book Title</label>
        <input type="text" id="title" name="title" placeholder="Enter the book title">
      </div>

      <div class="field">
        <label for="author">Author Name</label>
        <input type="text" id="author" name="author" placeholder="Enter the author name">
      </div>

      <div class="field">
        <label for="price">Price</label>
        <input type="number" id="price" name="price" placeholder="Enter the price">
      </div>

      <div class="divider"></div>

      <button type="submit" class="btn-submit">Submit Book</button>

    </form>

    <a href="/springmvc_bookmanagementsystem/books" class="back-link">
      <span>←</span> Back to Book List
    </a>
  </div>
</div>

</body>
</html>
