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
        <!-- Screen Levels start-->
        <div class="modal modal-xl" id="screen_levels" tabindex="-1">
            <div class="modal-dialog modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="screen_title">Screen Levels</h5>
                        <input type="hidden" id="screen_id_selected">
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col">
                                <input type="text" id="level" placeholder="Screen Level" class="form-control">
                            </div>
                            <div class="col">
                                <input type="number" id="rows" class="form-control" placeholder="Rows">
                            </div>
                            <div class="col">
                                <input type="number" id="cols" class="form-control" placeholder="Cols">
                            </div>
                            <div class="col">
                                <button type="button" id="new_level" class="btn btn-primary d-flex align-item-center">
                                    <span class="material-icons me-3">add</span>
                                    New Level
                                </button>
                            </div>
                        </div>
                        <div id="all_levels">

                        </div>
                        <div class="text-center">
                            <img src="static/media/images/screen.jpg" class="w-50 mt-5" style="height:30px">
                        </div>
                    </div>
                    <div class="modal-footer">
                        <!-- <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button> -->
                        <button type="button" id="save_level" disabled class="btn btn-primary">Save</button>
                    </div>
                </div>
            </div>
        </div>
        <!-- Screen Levels end-->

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
                            <li class="breadcrumb-item active">Manager Dashboard</li>
                        </ol>
                    </nav>
                </div>
            </div>
            <!-- Breadcrumb end-->

            <!-- Page Controls start -->
            <div class="row">
                <div class="col-lg fs-3 fw-semibold">All Screens</div>
                <div class="col-lg pe-5">
                    <div class="row">
                        <div class="col">
                            <input type="text" id="screen_label" placeholder="Enter Screen Label"
                                class="ms-auto w-50 form-control">
                        </div>
                        <div class="col-auto">
                            <button type="button" id="new_screen" class="btn btn-success d-flex align-items-center">
                                <span class="material-icons me-3">add</span>
                                New Screen</button>
                        </div>
                    </div>
                </div>
            </div>

            <hr>
            <!-- Page Controls end -->

            <!-- All Screens start-->
            <div class="row">
                <div class="col">
                    <div class="alert alert-secondary d-none d-flex align-items-center justify-content-center"
                        style="height:200px">
                        No Records Found...!!
                    </div>
                    <div class="row" id="all_screens">

                    </div>
                    
                </div>
            </div>
            <!-- All Screens end-->
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <script src="static/js/header.js"> </script>

        <script>
            let row_label = 65; //65: A
            let disabled_chairs = '';
            let disabled_chairs_count = 0; 
            let flag = false;

            const all_screens = document.querySelector('#all_screens');

            const screen_label = document.querySelector('#screen_label');
            const new_screen = document.querySelector('#new_screen');

            const screen_title = document.querySelector('#screen_title');
            const screen_id_selected = document.querySelector('#screen_id_selected');

            const level = document.querySelector('#level');
            const rows = document.querySelector('#rows');
            const cols = document.querySelector('#cols');
            const new_level = document.querySelector('#new_level');
            const save_level = document.querySelector('#save_level');
            const all_levels = document.querySelector('#all_levels');

            const screen_levels = new bootstrap.Modal('#screen_levels');
            console.log(screen_levels, ' ~~~~~~~~ $$$$ ###')

            const cleanLevelModal = () => {
                level.value = '';
                rows.value = '';
                cols.value = '';
                all_levels.innerHTML = '';

                row_label = 65; //65: A
                disabled_chairs = '';
                disabled_chairs_count = 0; 
                flag = false;

                save_level.disabled = true;
                new_level.disabled = false;
            };   
            
            const showAllSeating = (rowCount, colCount, disabled, isNew) => {
                console.log(rowCount, colCount, disabled, isNew)
                let table = document.createElement('table');
                table.classList.add('mb-5');
                table.classList.add('mt-4');
                table.classList.add('m-auto');

                for(i=0;i<rowCount+1;i++) {
                    let row = table.insertRow(i);

                    if(i==0) {
                        for(k=0;k<colCount+1;k++) {
                            let cell = row.insertCell(k);
                            if(k!=0) {
                                cell.innerText = k;
                                cell.classList.add('bg-secondary-subtle');
                                cell.classList.add('p-1');
                                cell.classList.add('fw-bolder');
                                cell.classList.add('text-secondary');
                                // cell.classList.add('fs-5');
                                cell.classList.add('text-center');
                                cell.classList.add('border-end');
                                cell.classList.add('border-white');
                            }
                            cell.classList.add('position-sticky');
                            cell.classList.add('top-0'); 
                        }
                    } else {                        
                        for(j=0;j<colCount+1;j++) {
                            let col = row.insertCell(j);
                            col.classList.add('justify-content-center');
                            if(j==0) {
                                col.innerText = String.fromCharCode(row_label++);
                                col.classList.add('position-sticky');
                                col.classList.add('start-0'); 
                                col.classList.add('bg-secondary');
                                col.classList.add('p-2');
                                col.classList.add('fw-semibold');
                                col.classList.add('text-white');
                                col.classList.add('border-bottom');
                                col.classList.add('border-white');
                            } else {
                                let img = document.createElement('img');
                                if(isNew) {
                                    img.src = 'static/media/images/chair.png';
                                    img.flag = true;
                                } else {
                                    let crLb = String.fromCharCode(row_label-1)+j+',';
                                    if(disabled.includes(crLb)) {
                                        img.src = 'static/media/images/buffer.png';
                                        img.flag = false;
                                    } else {
                                        img.src = 'static/media/images/chair.png';
                                        img.flag = true;
                                    }
                                } 
                                img.style.width = '26px';
                                col.classList.add('p-1');
                                img.classList.add('d-block');
                                img.classList.add('mx-auto');
                                img.classList.add('x');

                                img.flag = true;
                                img.col = col.cellIndex;
                                img.label = String.fromCharCode(row_label-1);
                                img.title = String.fromCharCode(row_label-1)+col.cellIndex;

                                img.style.cursor = 'pointer';

                                col.append(img);
                            }
                        }

                        resetChairArrangement(row);
                    }

                    
                }//for loop end

                if(isNew) {
                    table.addEventListener('click', (ev) => {
                        let elm = ev.target.closest('.x');
                        if(elm) {
                            let pR = elm.parentNode.parentNode;
                            let pC = elm.parentNode;
                            let currentCell = pR.cells[0].innerText+pC.cellIndex;
                            if(elm.flag) {
                                elm.src = 'static/media/images/buffer.png';
                                elm.flag = false;
                                disabled_chairs += currentCell+',';
                                disabled_chairs_count++;
                            } else {
                                elm.src = 'static/media/images/chair.png';
                                elm.flag = true;
                                disabled_chairs = disabled_chairs.replace(currentCell+',','');
                                disabled_chairs_count--;
                            }
                            // console.log(disabled_chairs);

                            resetChairArrangement(pR);
                        }
                    });
                }

                all_levels.classList.add('overflow-auto');
                all_levels.classList.add('vertical-scrollable');
                all_levels.append(table);
            };

            const saveLevel = async () => {
                let response = await fetch('save_level.do?screen_id='+screen_id_selected.value+'&level='+level.value+'&rows='+rows.value+'&cols='+cols.value+'&disabled_chairs='+disabled_chairs+'&disabled_chairs_count='+disabled_chairs_count);
                let result = await response.text();

                return result;
            };

            save_level.addEventListener('click', () => {
                saveLevel().then((data)=>{
                    if(data == 'true') {
                        cleanLevelModal();
                        // new bootstrap.Modal('#screen_levels').hide();
                        screen_levels.hide();
                    }
                }).catch((err)=>{
                    console.log(err);
                });
            });

            const resetChairArrangement = (pR) => {
                let len = pR.cells.length;
                let i = 1;
                for(j=1;j<len;j++) {
                    let img = pR.cells[j].children[0];
                    console.log('--------------')
                    console.log(pR.cells[j].children[0])
                    console.log('--------------')
                    if(img.flag) {
                        // img.col = i-1;
                        img.setAttribute('title', pR.cells[0].innerText + i++);
                    } 
                }
            };

            new_level.addEventListener('click', () => {
                let rowCount = parseInt(rows.value);
                let colCount = parseInt(cols.value);
                disabled_chairs = '';
                disabled_chairs_count = 0;
                
                let isNew = true;
                showAllSeating(rowCount,colCount,'',isNew);

                save_level.disabled = false;
                new_level.disabled = true;
            });

            const collectAllLevels = async (screenId) => {
                let response = await fetch('collect_all_levels.do?screen_id='+screenId);
                let result = await response.json();

                return result;
            };


            const collectAllScreens = async () => {
                let response = await fetch('all_screens.do');
                let result = await response.json();

                return result;
            };

            let allScreenLabels = [];
            collectAllScreens().then((data) => {
                if (data != 'no') {
                    for (let next of data) {
                        allScreenLabels.push(next.label);
                        createScreenThumbnail(next.label,next.screenId);
                    }

                    all_screens.addEventListener('click', (ev) => {
                        let screen = ev.target.closest('.screens');
                        if (screen != null) {
                            screen_title.innerText = 'Screens Levels for Screen: ' + screen.id;
                            screen_id_selected.value = screen.screen_id;

                            cleanLevelModal();
                            collectAllLevels(screen.screen_id).then((data)=>{
                                let isNew = false;
                                for(let nextLevel of data) {
                                    showAllSeating(nextLevel.rows, nextLevel.columns, nextLevel.disabled, isNew);
                                } 
                                
                                //console.log(data); //----------------
                            }).catch((err)=>{
                                console.log(err);
                            });

                            screen_levels.show();
                        }
                    });
                } else {
                    window.location = 'index.do';
                }
            }).catch((error) => {
                console.log(error);
            });



            const saveScreen = async () => {
                let response = await fetch('save_screen.do?label=' + screen_label.value);
                let result = await response.text();

                return result;
            };

            const createScreenThumbnail = (screenLabel,screenId) => {
                let col = document.createElement('div');
                col.className = 'col';

                let card = document.createElement('div');
                card.classList.add('card');
                card.style.width = '18rem';
                card.classList.add('mb-5');
                // card.classList.add('screens');
                // card.id = screenLabel;
                // card.screen_id = screenId;

                let img = document.createElement('img');
                img.src = 'static/media/images/screen.png';
                img.classList.add('card-img-top');
                img.classList.add('shadow');
                img.classList.add('screens');
                img.id = screenLabel;
                img.screen_id = screenId;

                card.append(img);

                let card_body = document.createElement('div');
                card_body.classList.add('card-body');

                let card_title = document.createElement('h3');
                card_title.classList.add('card-title');
                card_title.innerText = 'Screen ' + screenLabel;

                card_body.append(card_title);

                card.append(card_body);
                card.classList.add('p-3');
                card.classList.add('shadow');

                const card_footer = document.createElement('div');
                card_footer.classList.add('card-footer');
                card_footer.classList.add('d-flex');
                card_footer.classList.add('align-items-center');
                card_footer.innerHTML = '<a href="schedule.do" class="d-flex align-items-center text-decoration-none"><span class="material-icons ms-auto">calendar_month</span>&nbsp;&nbsp;Schedules</a>';
                card_footer.innerHTML += '<span class="material-icons ms-auto text-success">edit</span>';
                card_footer.innerHTML += '<span class="material-icons ms-auto text-danger text-opacity-75">delete</span>';
                card.append(card_footer);

                col.append(card);

                all_screens.append(col);
            };

            new_screen.addEventListener('click', () => {
                let label = screen_label.value;
                if (label.trim().length != 0 && !allScreenLabels.includes(label)) {
                    saveScreen().then((data) => {
                        if (data != '0') {
                            createScreenThumbnail(label,data);
                            screen_label.value = '';
                            allScreenLabels.push(label);
                        } else
                            window.location = "index.do";
                    }).catch((err) => {
                        console.log(err);
                    });
                } else {
                    alert('Enter Valid Screen Label');
                }
            });
        </script>
    </body>

    </html>