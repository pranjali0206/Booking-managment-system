
const user_card_box = document.querySelector('#user_card_box');
const users = new Array('Multiplex', 'Audience', 'Producer');
const utype = document.querySelector('#utype');

const city_list = document.querySelector('#city_list');
const city_id = document.querySelector('#city_id');
const city = document.querySelector('#city');

const signup_title = document.querySelector('#signup_title');
const signup_form = document.forms[0];
const user_signup_report = document.querySelector('#user_signup_report');            

const user_signin_report = document.querySelector('#user_signin_report');

const message_box = new bootstrap.Modal('#message_box'); // modal:message
const message_title = document.querySelector('#message_title'); // <h3>
const message = document.querySelector('#message'); //<p>

signup_form.addEventListener('submit', (ev) => {
    ev.preventDefault();

    const options = city_list.options;
    for (i = 0; i < options.length; i++) {
        if (options[i].value == city.value) {
            // console.log(options[i].id);
            city_id.value = options[i].id;
        }
    }

    signup_form.submit();
});

user_card_box.addEventListener('click', (event) => {
    event.preventDefault();

    const card = event.target.closest('.user_type');

    if (card) {
        utype.value = card.id == 'a1' ? 3 : card.id == 'a2' ? 1 : 2;
        signup_title.innerText = 'SignUp '.concat(card.id == 'a1' ? 'Multiplex' : card.id == 'a2' ? 'Audience' : 'Producer');
    }
});

const showMessageBox = () => {
    message.classList.add('text-danger');
    message.classList.add('text-center');
    
    setTimeout(()=>{
        message_box.show();
    },1000);
};

if (user_signup_report.value) {
    if (user_signup_report.value == 'true') {
        console.log(true);
    } else {
        message.innerHTML = 'Either Email and/or Contact already in use...!!!';
        // message.classList.add('text-danger');
        // message.classList.add('text-center');
        
        // setTimeout(()=>{
        //     message_box.show();
        // },1000);
        showMessageBox();
    }
}

if(user_signin_report.value) {
    switch(parseInt(user_signin_report.value)) {
        case -1:
            message.innerHTML = 'Account with the given Email does not exist...!!!';
            break;    
        case 0:
            message.innerHTML = 'Incorrect Password...!!!';
            break;    
        case 2:
            message.innerHTML = 'Your account is Inactive...!!! Please click here to get an account activation link to your email... <a href="send_activation_link.do?email=${param.email}">Activation Link</a>';
            break;    
        case 3:
            message.innerHTML = 'Your account is Closed by you...!!! Please click here to get an account activation link to your email... <a href="send_activation_link.do?email=${param.email}">Reopen My Account</a>';
            break;    
        case 4:
            message.innerHTML = 'Your account is Blocked...!!!';
    }

    // message.classList.add('text-danger');
    // message.classList.add('text-center');
    // setTimeout(()=>{
    //     message_box.show();

    // },1000);
    showMessageBox();
}
        