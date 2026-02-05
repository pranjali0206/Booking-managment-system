<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- SignUp SignIn Success Fail Handling -->
<input type="hidden" id="user_signup_report" value="${param.signup}">
<input type="hidden" id="user_signin_report" value="${param.signin_status}">

<!-- SignUp Step-3 (Signup/SignIn Fail) Modal ---- start -->
<div class="modal fade" id="message_box" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="message_title">SignUp</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div>
                    <span class="material-icons d-block fs-3 ms-5 mb-2">cancel</span> 
                    <p id="message"></p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#signupbox">SignUp</button>
            </div>
        </div>
    </div>
</div>
<!-- SignUp Step-3 (Signup Fail) Modal ---- end -->

<!-- SignUp Step-2 Modal ---- start -->
<div class="modal" id="signup_form" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="signup.do" method="post">
                <div class="modal-header">
                    <h5 class="modal-title" id="signup_title">SignUp ----</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="user_type_id" id="utype">
                    <div class="mb-3">
                        <label for="name">Name</label>
                        <input type="text" class="form-control" name="name" id="name" required>
                    </div>
                    <div class="mb-3">
                        <label for="email">Email</label>
                        <input type="email" autocomplete="off" class="form-control" name="email" id="email"
                            required>
                    </div>
                    <div class="mb-3">
                        <label for="password">Password</label>
                        <input type="password" class="form-control" name="password" id="password" required>
                    </div>
                    <div class="mb-3">
                        <label for="contact">Contact</label>
                        <input type="number" class="form-control" name="contact" id="contact" required>
                    </div>
                    <div class="mb-3">
                        <label for="city">City</label>
                        <input list="city_list" autocomplete="off" type="text" class="form-control" name="city"
                            id="city" required>
                        <input type="hidden" name="city_id" id="city_id">
                        <datalist id="city_list">
                            <c:forEach var="ct" items="${cities}">
                                <option value="${ct.city}(${ct.state.state})" id="${ct.cityId}">
                            </c:forEach>
                        </datalist>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="submit" class="btn btn-primary">SignUp</button>
                </div>
            </form>
        </div>
    </div>
</div>
<!-- SignUp Step-2 Modal ---- end -->

<!-- SignIn Step-1 Modal ---- start -->
<div class="modal fade" id="signin_form" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="signin.do" method="post">
                <div class="modal-header">
                    <h5 class="modal-title" id="signin_title">SignIn</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">                            
                    <div class="mb-3">
                        <label for="signin_email">Email</label>
                        <input type="email" autocomplete="off" class="form-control" name="signin_email" id="signin_email"
                            required>
                    </div>
                    <div class="mb-3">
                        <label for="signin_password">Password</label>
                        <input type="password" class="form-control" name="signin_password" id="signin_password" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <div class="form-check me-auto">
                        <input type="checkbox" name="manager" id="manager" class="form-check-input">
                        <label for="manager" class="form-check-label">I am a Multiplex Manager</label>
                    </div>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="submit" class="btn btn-primary">SignIn</button>
                </div>
            </form>
        </div>
    </div>
</div>
<!-- SignIn Step-1 Modal ---- end -->

<!-- SignUp Step-1 Modal ---- start -->
<div class="modal fade" id="signupbox" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Create Account</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body mb-4">
                <div class="container">
                    <div id="user_card_box" class="row justify-content-around">
                        <div class="col-lg-4">
                            <div class="card mx-auto user_type" id="a1" data-bs-toggle="modal"
                                data-bs-target="#signup_form" style="width: 12rem;box-shadow:7px 7px 10px #ddd">
                                <img src="static/media/images/multiplex.jpeg" class="card-img-top" alt="...">
                                <div class="card-body bg-secondary-subtle">
                                    <h5 class="card-title text-center">Multiplex Company</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4 my-4 my-lg-0">
                            <div class="card mx-auto user_type" id="a2" data-bs-toggle="modal"
                                data-bs-target="#signup_form" style="width: 12rem;box-shadow:7px 7px 10px #ddd">
                                <img src="static/media/images/audience.jpeg" class="card-img-top" alt="...">
                                <div class="card-body bg-secondary-subtle">
                                    <h5 class="card-title text-center">Audience</h5>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="card mx-auto user_type" id="a3" data-bs-toggle="modal"
                                data-bs-target="#signup_form" style="width: 12rem;box-shadow:7px 7px 10px #ddd">
                                <img src="static/media/images/producer.jpg" class="card-img-top" alt="...">
                                <div class="card-body bg-secondary-subtle">
                                    <h5 class="card-title text-center">Producer</h5>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- SignUp Modal step-1 ---- end -->

<div class="row">
    <div class="col">
        <nav class="navbar navbar-expand-lg bg-body-tertiary">
            <div class="container-fluid">
                <a class="navbar-brand" href="index.do">BMT</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                    data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
                    aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link active" aria-current="page" href="index.do">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#">Link</a>
                        </li>                                    
                    </ul>
                    <form action="search.do" class="d-flex" role="search">
                        <input class="form-control me-2" type="search" placeholder="Search"
                            aria-label="Search">
                        <button class="btn btn-outline-success" type="submit">Search</button>
                    </form>

                    <div class="dropdown-center mx-0 mx-lg-3 mt-3 mt-lg-0">
                        <button class="btn btn-secondary dropdown-toggle d-flex align-items-center"
                            type="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <span class="material-icons">person</span>
                            <span class="ms-2">User</span>
                        </button>
                        <ul class="dropdown-menu">
                            <c:choose>
                                <c:when test="${not empty user}">
                                    <li>
                                        <span class="btn dropdown-item text-center">
                                            <img src="static/media/images/user.png" height="100"><br>
                                            <a href="profile.do">${user.email}</a>
                                        </span>
                                    </li>
                                    <li>
                                        <hr>
                                        <a href="logout.do" class="btn btn-danger dropdown-item d-flex align-items-center" >
                                            <span class="material-icons ms-auto">logout</span>
                                            <span class="ms-2 me-auto">Logout</span>
                                        </a>
                                    </li>
                                </c:when>
                                <c:otherwise>
                                    <li>
                                        <span class="btn dropdown-item d-flex align-items-center" data-bs-toggle="modal" data-bs-target="#signin_form">
                                            <span class="material-icons">login</span>
                                            <span class="ms-2">SignIn</span>
                                        </span>
                                    </li>
                                    <li>
                                        <span class="btn dropdown-item d-flex align-items-center" data-bs-toggle="modal"
                                            data-bs-target="#signupbox">
                                            <span class="material-icons">person_add</span>
                                            <span class="ms-2">SignUp</span>
                                        </span>
                                    </li>
                                </c:otherwise>
                            </c:choose>
                        </ul>
                    </div>
                </div>
            </div>
        </nav>
    </div>
</div>


