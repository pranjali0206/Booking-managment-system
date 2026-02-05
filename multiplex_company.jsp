<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Icons">
</head>

<body>
    <div class="offcanvas offcanvas-end" tabindex="-1" id="addmultiplex" aria-labelledby="offcanvasLabel">
        <div class="offcanvas-header">
            <h5 class="offcanvas-title" id="offcanvasLabel">New Multiplex</h5>
            <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
        </div>
        <div class="offcanvas-body">
            <form action="save_multiplex.do" method="post">
                <div class="mb-3">
                    <label for="name" class="fw-semibold">Multiplex Name</label>
                    <input type="text" name="name" id="name" maxlength="70" required class="form-control">
                </div>
                <div class="mb-3">
                    <label for="manager_name" class="fw-semibold">Manager Name</label>
                    <input type="text" name="manager" id="manager_name" maxlength="35" required class="form-control">
                </div>
                <div class="mb-3">
                    <label for="email" class="fw-semibold">Email</label>
                    <input type="email" name="email" id="email" maxlength="255" required class="form-control">
                </div>
                <div class="mb-3">
                    <label for="password" class="fw-semibold">Password</label>
                    <input type="password" name="password" id="password" maxlength="12" required class="form-control">
                </div>
                <div class="mb-3">
                    <label for="address" class="fw-semibold">Address</label>
                    <textarea name="address" id="address" required class="form-control"></textarea>
                </div>
                <div class="mb-3">
                    <label for="city" class="fw-semibold">City</label>
                    <select name="city_id" id="city" required class="form-select">
                        <option value="0">Select</option>
                        <c:forEach var="city" items="${cities}">
                            <option value="${city.cityId}">${city.getCity()}(${city.state.state})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="contact" class="fw-semibold">Contact</label>
                    <input type="number" name="contact" id="contact" required class="form-control">
                </div>
                <button type="submit" class="btn btn-primary">Save</button>
            </form>
        </div>
    </div>

    <div class="container">
        <!-- header start -->
        <c:import url="header.jsp" />
        <!-- header end -->

        <!-- Breadcrumb start-->
        <div class="row my-3">
            <div class="col">
                <nav>
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="index.do">Home</a></li>
                        <li class="breadcrumb-item active">Multiplex Dashboard</li>
                    </ol>
                </nav>
            </div>
        </div>
        <!-- Breadcrumb end-->

        <!-- Page Controls start -->
        <div class="row">
            <div class="col-md-3">
                <div class="input-group">
                    <span class="input-group-text fw-semibold">Location: </span>
                    <select id="city" class="form-select">
                        <option value="0">Select</option>
                    </select>
                </div>
            </div>
            <div class="col-lg pe-5">
                <button type="button" data-bs-toggle="offcanvas" data-bs-target="#addmultiplex"  class="ms-auto btn btn-success d-flex align-items-center">
                    <span class="material-icons me-3">add</span>
                    New Multiplex</button>
            </div>
        </div>
        <hr>
        <!-- Page Controls end -->

        <!-- Multiplexes start -->
        <c:forEach var="multiplex" items="${multiplexes}" varStatus="sequence"> 
            <c:if test="${(sequence.count-1) % 4 == 0}">
                <c:set var="flag" value="true" scope="page" />
                <div class="row mt-5">
            </c:if>
                <div class="col-3">
                    <div class="card" style="width: 18rem;">
                        <img src="static/media/images/${multiplex.pic}" height="150" class="card-img-top" alt="...">
                        <div class="card-body">
                            <h5 class="card-title">${multiplex.name}</h5>
                            <p class="card-text overflow-y-auto" style="height:6rem">
                                ${multiplex.address}, ${multiplex.city.city}(${multiplex.city.state.state}), Contact: ${multiplex.contact}
                                
                            </p>
                            <a href="#" class="btn btn-primary">Screens <span class="badge">${multiplex.screens}</span></a>
                        </div>
                    </div>
                </div>
            <c:if test="${sequence.count != 0 and (sequence.count) % 4 == 0}">
                <c:set var="flag" value="false" scope="page" />
                </div><!-- Row Closed inside-->
            </c:if>
        </c:forEach>
        <c:if test="${flag != false}">
            </div> <!-- Row Closed outside-->
        </c:if>
        <!-- Multiplexes end -->
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"> </script>

    <script src="static/js/header.js"> </script>
</body>

</html>

