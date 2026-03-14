<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<form action="books/update">
       
       <input type="number" name="id" value="<%=request.getParameter("id")%>">
       <input type="text" name="title" value="<%=request.getParameter("title")%>">
       <input type="text" name="author" value="<%=request.getParameter("author")%>">
       <input type="number" name="price" value="<%=request.getParameter("price")%>">
       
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
<title>Edit Book — BookVault</title>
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
    --accent: #2d4fa0;
  }

  body {
    min-height: 100vh;
    background-color: var(--paper);
    background-image:
      radial-gradient(ellipse at 30% 10%, rgba(201,168,76,.12) 0%, transparent 60%),
      radial-gradient(ellipse at 90% 90%, rgba(20,33,61,.07) 0%, transparent 55%),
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
    background: linear-gradient(135deg, #1c2f54 0%, var(--navy) 100%);
    padding: 36px 40px 32px;
    position: relative;
    overflow: hidden;
    border-bottom: 3px solid var(--gold);
  }

  .card-header::before {
    content: '';
    position: absolute;
    top: -20px; right: -20px;
    width: 100px; height: 100px;
    border: 2px solid rgba(201,168,76,.2);
    border-radius: 50%;
  }

  .card-header .badge {
    display: inline-block;
    background: rgba(201,168,76,.18);
    border: 1px solid rgba(201,168,76,.35);
    color: var(--gold);
    font-size: .68rem;
    font-weight: 500;
    letter-spacing: .12em;
    text-transform: uppercase;
    padding: 4px 10px;
    border-radius: 2px;
    margin-bottom: 12px;
  }

  .card-header h1 {
    font-family: 'Playfair Display', serif;
    color: var(--gold-lt);
    font-size: 1.7rem;
    font-weight: 600;
    position: relative;
    z-index: 1;
  }

  .card-header .subtitle {
    color: rgba(232,213,163,.5);
    font-size: .8rem;
    margin-top: 6px;
    font-weight: 300;
    letter-spacing: .05em;
    position: relative;
    z-index: 1;
  }

  .card-body { padding: 40px; }

  .field { margin-bottom: 22px; }

  .field label {
    display: block;
    font-size: .7rem;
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
    border-color: var(--accent);
    background: #fff;
    box-shadow: 0 0 0 3px rgba(45,79,160,.10);
  }

  /* ID field — read-only style */
  .field input[name="id"] {
    background: #f4f1eb;
    color: var(--muted);
    cursor: not-allowed;
    border-style: dashed;
  }

  .divider { height: 1px; background: var(--border); margin: 30px 0; }

  .btn-row {
    display: flex;
    gap: 12px;
  }

  .btn-submit {
    flex: 1;
    padding: 14px;
    background: var(--accent);
    color: #fff;
    border: none;
    border-radius: 2px;
    font-family: 'Lato', sans-serif;
    font-size: .78rem;
    font-weight: 500;
    letter-spacing: .13em;
    text-transform: uppercase;
    cursor: pointer;
    transition: background .25s, transform .15s, box-shadow .25s;
  }

  .btn-submit:hover {
    background: #243f85;
    box-shadow: 0 8px 24px rgba(45,79,160,.3);
    transform: translateY(-1px);
  }
  .btn-submit:active { transform: translateY(0); }

  .btn-cancel {
    padding: 14px 20px;
    background: transparent;
    color: var(--muted);
    border: 1.5px solid var(--border);
    border-radius: 2px;
    font-family: 'Lato', sans-serif;
    font-size: .78rem;
    font-weight: 500;
    letter-spacing: .1em;
    text-transform: uppercase;
    text-decoration: none;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: border-color .2s, color .2s;
  }

  .btn-cancel:hover {
    border-color: var(--navy);
    color: var(--navy);
  }
</style>
</head>
<body>

<div class="card">
  <div class="card-header">
    <span class="badge">✏ Editing</span>
    <h1>Edit Book</h1>
    <p class="subtitle">Update the book details below</p>
  </div>

  <div class="card-body">
    <form action="books/update">

      <div class="field">
        <label for="id">Book ID</label>
        <input type="number" id="id" name="id" value="<%=request.getParameter("id")%>">
      </div>

      <div class="field">
        <label for="title">Book Title</label>
        <input type="text" id="title" name="title" value="<%=request.getParameter("title")%>">
      </div>

      <div class="field">
        <label for="author">Author Name</label>
        <input type="text" id="author" name="author" value="<%=request.getParameter("author")%>">
      </div>

      <div class="field">
        <label for="price">Price</label>
        <input type="number" id="price" name="price" value="<%=request.getParameter("price")%>">
      </div>

      <div class="divider"></div>

      <div class="btn-row">
        <a href="/springmvc_bookmanagementsystem/books" class="btn-cancel">Cancel</a>
        <button type="submit" class="btn-submit">Save Changes</button>
      </div>

    </form>
  </div>
</div>

</body>
</html>
