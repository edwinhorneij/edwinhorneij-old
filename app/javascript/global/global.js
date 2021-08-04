$(document).on('turbolinks:load', function() {
    setTimeout(function() {
        $('.alert-info, .alert-success, .alert-warning').hide('slow');
    }, 3000);
})
