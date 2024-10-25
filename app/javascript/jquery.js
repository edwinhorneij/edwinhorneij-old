import jquery from "jquery"

window.jQuery = jquery
window.$ = jquery

const hideAlert = function() {
    let alert = $('#alert');
    if (alert.length) {
        alert.hide(400);
    }
};

const setDeleteAlert = function() {
    $('td.actions a[data-turbo-method="delete"]').click(function(e){
        return confirm($(this).data('confirm'));
    });
}

$(document).on("ready turbo:load", function() {
    console.log("ready or turbo:load event fired");
    setTimeout(hideAlert, 3000);
    setDeleteAlert();
});
