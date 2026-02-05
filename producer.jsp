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
        <!-- Languages Offcanvas start -->
        <div class="offcanvas offcanvas-top" style="height: 75vh" tabindex="-1" id="languages_box"
            aria-labelledby="offcanvasLabel">
            <div class="offcanvas-header">
                <h5 class="offcanvas-title" id="offcanvasLabel">Languages</h5>
                <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
            </div>
            <div class="offcanvas-body">
                <!--style="max-width: 540px;"-->
                <div class="card mb-3 mx-auto shadow" style="width: 80%">
                    <div class="row g-0">
                        <div class="col-md-4 text-center">
                            <img src="static/media/images/multiplex.jpeg" id="movie_thumbnail" style="width:70%" class="img-fluid rounded-start my-4" alt="...">
                        </div>
                        <div class="col-md-8">
                            <div class="card-body my-4">
                                <h5 class="card-title border-bottom mb-4 pb-1" id="movie_title">Card title</h5>
                                <div>
                                    <div id="languages_added" class="d-none">

                                    </div>
                                    <fieldset id="new_language_box">
                                        <legend class="fs-6 fw-semibold ps-2 mb-2">ADD LANGUAGES &amp; DIMENSIONS</legend>

                                        <div class="row">
                                            <input type="hidden" id="movie_id_hidden">
                                            <div class="col-lg">
                                                <select id="language_id" class="form-select">
                                                    <option value="0">Select</option>
                                                    <c:forEach var="language" items="${languages}">
                                                        <option value="${language.languageId}">${language.name}</option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                            <div class="col-lg">
                                                <select id="dimension" class="form-select" size="3" multiple>
                                                    <option value="0">Select</option>
                                                    <option value="2">2D</option>
                                                    <option value="3">3D</option>
                                                    <option value="4">4D</option>
                                                    <option value="5">5D</option>
                                                    <option value="6">6D</option>
                                                    <option value="7">7D</option>
                                                </select>
                                            </div>
                                            <div class="col-lg">
                                                <button type="button" id="add_language_dimension" class="btn btn-primary px-3 d-flex align-items-center"><span class="material-icons">add</span> Add</button>
                                            </div>
                                        </div>
                                    </fieldset>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Languages Offcanvas end -->


        <!-- Add Movie Modal start -->
        <div class="modal fade" id="mbox" tabindex="-1">
            <div class="modal-dialog modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">New Movie</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form id="new_movie_form">
                            <div class="mb-3">
                                <label for="title" class="form-label fw-semibold">Title</label>
                                <input type="text" id="title" class="form-control">
                            </div>
                            <div class="mb-3">
                                <label for="genre_id" class="form-label fw-semibold">Genre</label>
                                <select id="genre_id" class="form-select">
                                    <option value="0">Select Genre</option>

                                    <c:forEach var="genre" items="${genres}">
                                        <option value="${genre.genreId}">${genre.genre}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="description" class="form-label fw-semibold">Description</label>
                                <textarea id="description" class="form-control" cols="25" rows="4"></textarea>
                            </div>
                            <div class="mb-3">
                                <label for="hours" class="form-label fw-semibold">Duration</label>
                                <div class="row g-2">
                                    <div class="col-3">
                                        <input type="number" id="hours" class="form-control" placeholder="Hours">
                                    </div>
                                    <div class="col-3">
                                        <input type="number" id="minutes" class="form-control" placeholder="Minutes">
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label for="certificate_id" class="form-label fw-semibold">Certificate</label>
                                <select id="certificate_id" class="form-select">
                                    <option value="0">Select Certificate</option>

                                    <c:forEach var="certificate" items="${certificates}">
                                        <option value="${certificate.certificateId}">${certificate.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="thumbnail" class="form-label fw-semibold">Thumbnail</label>
                                <input type="file" id="thumbnail" class="form-control">
                            </div>
                            <div class="mb-3">
                                <label for="launch_date" class="form-label fw-semibold">Launch Date</label>
                                <input type="date" id="launch_date" class="form-control">
                            </div>
                            <div class="mb-3">
                                <label for="director" class="form-label fw-semibold">Director</label>
                                <input type="text" id="director" class="form-control">
                            </div>
                        </form>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        <button type="button" id="save_movie" class="btn btn-primary">Save</button>
                    </div>
                </div>
            </div>
        </div>
        <!-- Add Movie Modal end -->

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
                            <li class="breadcrumb-item active">Producer Dashboard</li>
                        </ol>
                    </nav>
                </div>
            </div>
            <!-- Breadcrumb end-->

            <!-- Page Controls start -->
            <div class="row">
                <div class="col-lg fs-3 fw-semibold">All Movies</div>
                <div class="col-lg pe-5">
                    <button type="button" id="new_movie" data-bs-toggle="modal" data-bs-target="#mbox"
                        class="btn btn-success d-flex align-items-center ms-auto">
                        <span class="material-icons me-3">add</span>
                        New Movie</button>
                </div>
            </div>

            <hr>
            <!-- Page Controls end -->

            <div class="row justify-content-start" id="all_movies">

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>



        <script>
            const title = document.querySelector('#title');
            const genre_id = document.querySelector('#genre_id');
            const description = document.querySelector('#description');
            const certificate_id = document.querySelector('#certificate_id');
            const hours = document.querySelector('#hours');
            const minutes = document.querySelector('#minutes');
            const thumbnail = document.querySelector('#thumbnail');
            const director = document.querySelector('#director');
            const launch_date = document.querySelector('#launch_date');

            const save_movie = document.querySelector('#save_movie');
            const all_movies = document.querySelector('#all_movies');
            const new_movie_form = document.querySelector('#new_movie_form');
            const movie_thumbnail = document.querySelector('#movie_thumbnail');
            const movie_title = document.querySelector('#movie_title');

            const language_id = document.querySelector('#language_id');
            const dimension = document.querySelector('#dimension');
            const movie_id_hidden = document.querySelector('#movie_id_hidden');
            const add_language_dimension = document.querySelector('#add_language_dimension');
            const languages_added = document.querySelector('#languages_added');

            let mbox = new bootstrap.Modal('#mbox');

            const saveMovieLanguageAndDimension = async () => {
                let url = 'save_movie_language_dimensions.do?language_id=' + language_id.value + '&movie_id=' + movie_id_hidden.value;
                
                let options = dimension.selectedOptions;

                for(i=0;i<options.length;i++) {
                    url += '&dimension='+options[i].value;
                }
                console.log(url);   
                
                let response = await fetch(url);
                let result = await response.text();

                return result;
            }; 

            add_language_dimension.addEventListener('click', () => { 
                saveMovieLanguageAndDimension().then((data)=>{
                    if(data == 'success') {
                        languages_added.innerText = language_id.options[language_id.selectedIndex].innerText;
                        languages_added.classList.remove('d-none');
                    }
                }).catch((error)=>{
                    console.log(error);
                });
            });

            const collectAllMovies = async () => {
                let response = await fetch('collect_all_movies.do');
                let result = await response.json();

                return result;
            };

            const showAllMovies = () => {
                collectAllMovies().then((data) => {
                    if (data != 'expired') {
                        all_movies.innerHTML = '';
                        for (let movie of data) {
                            all_movies.innerHTML += '<div class="col-3 mb-4">' +
                                '<div class="card p-2" style="width: 18rem;">' +
                                '<img id="_'+ movie.movieId +'" src="download_media.do?thumbnail=' + movie.thumbnail + '" class="card-img-top img-thumbnail" style="height:14rem">' +
                                '<div class="card-body">' +
                                    '<h5 id="t_'+ movie.movieId +'" class="card-title">' + movie.title + '</h5>' +
                                    '<p class="card-text">' + movie.description.substr(0, 100) + '... <a class="fw-semibold text-primary btn" data-bs-toggle="popover" data-bs-title="Description" data-bs-trigger="focus" data-bs-content="' + movie.description + '" tabindex="0">more</a></p>' +
                                    '<div>' +
                                        '<small class="me-2 p-2 badge text-bg-primary" data-bs-toggle="tooltip" data-bs-title="Duration">' + Math.floor(movie.duration / 60) + 'h - ' + movie.duration % 60 + 'm</small>' +
                                        '<small class="me-2 p-2 badge text-bg-primary" data-bs-toggle="tooltip" data-bs-title="Genre">' + movie.genre.genre + '</small>' +
                                        '<small class="me-2 p-2 badge text-bg-primary" data-bs-toggle="tooltip" data-bs-title="Certificate">' + movie.certificate.name + '</small>' +
                                    '</div>' +
                                '</div>' +
                                '<div class="card-footer">' +
                                    '<button id="'+ movie.movieId +'" type="button" data-bs-toggle="offcanvas" data-bs-target="#languages_box" class="lang_btn btn btn-sm btn-primary d-flex align-items-center"><span class="material-icons">add</span> Languages</button>' +
                                '</div>' +
                                '</div>' +
                                '</div>';
                        }

                        const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]');
                        const tooltipList = [...tooltipTriggerList].map(tooltipTriggerEl => new bootstrap.Tooltip(tooltipTriggerEl));

                        const popoverTriggerList = document.querySelectorAll('[data-bs-toggle="popover"]');
                        const popoverList = [...popoverTriggerList].map(popoverTriggerEl => new bootstrap.Popover(popoverTriggerEl));

                        // const popover = new bootstrap.Popover('.popover-dismiss', {
                        //     trigger: 'focus'
                        // });

                        all_movies.addEventListener('click', (event) => {
                            let elm = event.target.closest('.lang_btn');
                            if(elm) {
                                movie_thumbnail.src = document.querySelector('#_'+elm.id).src;
                                movie_title.innerText = document.querySelector('#t_'+elm.id).innerText;
                                movie_id_hidden.value = elm.id;
                            }
                        });
                    } else {
                        window.location = 'index.do';
                    }
                }).catch((err) => {
                    console.log(err);
                });
            };

            showAllMovies();

            const saveMovie = async () => {
                const formData = new FormData();
                formData.append('thumbnail', thumbnail.files[0]);
                formData.append('title', title.value);
                formData.append('genre_id', genre_id.value);
                formData.append('description', description.value);
                formData.append('certificate_id', certificate_id.value);
                formData.append('duration', parseInt(hours.value) * 60 + parseInt(minutes.value));
                formData.append('director', director.value);
                formData.append('launch_date', launch_date.value);

                let response = await fetch('save_movie.do', {
                    method: 'post',
                    body: formData
                });

                let result = await response.text();

                return result;
            };

            save_movie.addEventListener('click', () => {
                saveMovie().then((data) => {
                    if (data == 'saved') {
                        mbox.hide();
                        showAllMovies();

                        new_movie_form.reset();
                    } else if (data == 'expired') {
                        window.location = 'index.do';
                    }
                }).catch((err) => {
                    console.log(err);
                });

            });

        </script>

        <script src="static/js/header.js"> </script>
    </body>

    </html>