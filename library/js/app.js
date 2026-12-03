$(document).ready(function(){
    var item, item1, title, author, publisher, bookLink, bookImg, bookIsbn, title1, author1, publisher1, bookLink1, bookImg1, bookIsbn1;
    var item1, title2, author2, publisher2, bookLink2, bookImg2, bookIsbn2;
    var outputList = document.getElementById("list-output");
    var bookUrl="https://www.googleapis.com/books/v1/volumes?q=";
    var placeHldr = '<img src="https://via.placeholder.com/150">';
    var searchData;

    $("#search").click(function(){
        outputList.innerHTML=""
        searchData = $("#search-box").val();

        if(searchData === "" || searchData === null) {
            displayError();
        }else{
            $.ajax({
                url: bookUrl + searchData,
                dataType: "json",
                success: function(response){
                    console.log(response)
                     if(response.totalItem === 0){
                        alert("no results! .... try again")
                    }else{
                        $("#title").animate('margin-top: 10px',1000);
                        $(".book-list").css('visibility: visible');
                        displayResults(response);
                    }
                },
                error: function() {
                    alert("Something went wrong!....<br/>"+"Try again!");
                }
            });
        }
        $("#search-box").val("");
    });

    function displayResults(res){
        for(var i=0; i< res.items.length; i+=2){
            item = res.items[i];
            title1 = item.volumeInfo.title;
            author1 = item.volumeInfo.author;
            bookLink1 = item.volumeInfo.previewLink;
            publisher1 = item.volumeInfo.publisher;
            description1 = item.volumeInfo.description; 
            bookImg1 = (item.volumeInfo.imageLinks) ? item.volumeInfo.imageLinks.thumbnail : placeHldr;

            item1 = res.items[i+1];
            title2 = item1.volumeInfo.title;
            author2 = item1.volumeInfo.author;
            bookLink2 = item1.volumeInfo.previewLink;
            publisher2 = item1.volumeInfo.publisher;
            description2= item1.volumeInfo.description;
            bookImg2 = (item1.volumeInfo.imageLinks) ? item1.volumeInfo.imageLinks.thumbnail : placeHldr;



            outputList.innerHTML += '<div class="row mt-4">' + formatOutput(bookImg1, title1, author1, publisher1, bookLink1, description1) + formatOutput(bookImg2, title2, author2, publisher2, bookLink2, description2) + '</div>';

       }
    }

    function formatOutput(bookImg, title, author, publisher, bookLink, bookIsbn){
        var viewerUrl = 'book.html?isbn='+author;
                    console.log(bookImg)

        var htmlCard ='<div class="col-lg-6" > <div class="row no-gutters"> <div class="col-md-4"> <img src="'+bookImg+'" class="card-img" alt="..."> </img></div><div class="col-md-8"><div class="card-body"> <h5 class="card-title">${title.trim()}</h5> <p class="card-text">Author: ${author.trim()}</p><p class="card-text">Publisher: ${publisher.trim()}</p> <a target="_blank" href="${viewUrl.trim()}" class="btn btn-secondary">Read Book</a> </div></div></div></div>'

      return htmlCard;                    
    }

    function displayError(){
        alert("search item can be empty");
    }

});