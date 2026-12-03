<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>


<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.DBFrameworkGeneralLogin,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>
<%@ page import="java.util.*, java.util.Collections, java.util.Date, javax.mail.*, javax.mail.internet.*" %>
 <%@ page  import="java.awt.*, java.text.SimpleDateFormat" %> 
<%@ page  import="java.io.*" %>

<%

Date date1 = new Date();
Calendar calendar = new GregorianCalendar();
calendar.setTime(date1);
int year1 = calendar.get(Calendar.YEAR);
int monthno =  calendar.get(Calendar.MONTH);
String sessionyear = "", term="";
Iterator it61=null;
Collection allLessou1 = new ArrayList();
int year2 =0;
if(monthno < 7){
year2 = year1-1;
System.out.println("in the test"+year1+","+year2);
try {
     sessionyear = ""+year2+"/"+year1;

}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);
try {
     sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}
}


DBFrameworkGeneralLogin  report22 = new DBFrameworkGeneralLogin();


String term6 = term;
 Subject role4 = new Subject();

Iterator it34 = null;
Iterator it341 = null;
Collection allLesson45 = new ArrayList();
Iterator it45 = null;
final String ster= "Public";
try {
allLesson45 = report22.getAllSchoolLectureUniversityPublic(ster);
}catch(Exception e){
e.printStackTrace();
}

if (null != allLesson45 ){
  it45 = allLesson45.iterator();
}
request.getSession().getAttribute("USER");

%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>OES University Educational Resources List</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta
      name="description"
      content="...bring out of school back to school."
    />
    <link
      href="https://er.oes.com.ng/css/theme-course.css"
      rel="stylesheet"
      type="text/css"
      media="all"
    />
    <link
      rel="preload"
      as="font"
      href="https://er.oes.com.ng/fonts/Inter-UI-upright.var.woff2"
      type="font/woff2"
      crossorigin="anonymous"
    />
    <link
      rel="preload"
      as="font"
      href="https://er.oes.com.ng/fonts/Inter-UI.var.woff2"
      type="font/woff2"
      crossorigin="anonymous"
    />
    <link rel="stylesheet" href="https://er.oes.com.ng/css/style.css" />

    <style>

      .header {
        background-image: url('https://www.gannett-cdn.com/presto/2020/11/10/PMJS/138a4c30-8f64-4e29-96d8-26b4efd5d07a-Obrien_teacher_5.jpg?width=2160');
        background-position: center;
        background-size: cover;
        background-repeat: no-repeat;
        height: 100vh;
      }
      .topheader {
        background-color:aliceblue;
      }

    </style>
  <style>
    .contenedor{
      display: block; 
      margin: 20px auto; 
      width: 100%; 
      max-width: 600px;  
    }
    .reproductor { 
      display: block; 
      width: 100%; 
      height: 100%; 
      padding-bottom: 56.25%; 
      overflow: hidden; 
      position: relative; 
      cursor: hand; 
      cursor: pointer; 
    }
    img.imagen-previa { 
       display: block; 
       left: 0; 
       bottom: 0;
       margin: auto; 
       max-width: 100%; 
       width: 100%; 
       position: absolute; 
       right: 0; 
       top: 0; 
       height: auto 
    }
    div.youtube-play { 
       height: 64px; 
       width: 64px; 
       left: 50%; 
       top: 50%; 
       margin-left: -36px; 
       margin-top: -36px;
       opacity:0.7;
       position: absolute; 
       background:   url("https://cdn2.iconfinder.com/data/icons/social-icons-color/512/youtube-64.png") no-repeat; 
    }
    div.youtube-play:hover{
       opacity:1; 
    }
    #youtube-iframe { 
       width: 100%; 
       height: 100%;  
       position: absolute; 
       top: 0; 
       left: 0; 
    }
    .readmore {
    white-space: nowrap; 
    width: 18em; 
    overflow: hidden;
    text-overflow: ellipsis;
    border: 0px solid #000;
}

.flex{
  display: flex;  
}

.justify-between{
  justify-content: space-between;
}

.items-center{
  align-items: center;
}

.price-logo{
  position: relative;
  height: 60px;
  margin-top: -50px;
  padding: 0px 15px;
  /* background-color: #fff;  */
}
    </style>
    <script>
      const api_urls = 'https://applications.oes.com.ng/OESWebApp/getallersschoollecture.do'
  
      async function getLectures(){
        const response = await fetch(api_urls);
        const data = await response.json();
        console.log(data);
      }

      getLectures();
    </script>
  </head>

  <body>
    <div class="navbar-container topheader">
      <nav
        class="navbar navbar-expand-lg"
        data-sticky="top"
      >
        <div class="container">
          <a class="navbar-brand fade-page" href="https://er.oes.com.ng">
            <img src="https://er.oes.com.ng/img/oes logo.jpg" alt="OES logo" style="width: 70px;"><span> <font color="000">Online Education Resources</font></span>
          </a>
          <button
            class="navbar-toggler"
            type="button"
            data-toggle="collapse"
            data-target=".navbar-collapse"
            aria-expanded="false"
            aria-label="Toggle navigation"
          >
            <img
              class="icon navbar-toggler-open"
              src="img/menu.svg"
              alt="menu interface icon"
              data-inject-svg
            />
            <img
              class="icon navbar-toggler-close"
              src="img/cross.svg"
              alt="cross interface icon"
              data-inject-svg
            />
          </button>
          <div class="collapse navbar-collapse justify-content-end">
            <div class="py-2 py-lg-0">
              <ul class="navbar-nav">
                <!-- li class="nav-item">
                  <a href="product.html" class="nav-link">Product</a>
                </li -->
                <li class="nav-item">
                  <a href="https://applications.oes.com.ng/OESWebApp/erregister.do" class="btn btn-sm-0 btn-primary mx-2"
              >REGISTER/UPLOAD LECTURE</a>

                </li>
              </ul>
            </div>
          </div>
        </div>
      </nav>
    </div>

    <section class="text-dark text-center o-hidden bg-primary-3 header">
      <div class="container">
        <div class="row justify-content-center">
          <div class="col-xl-7 col-lg-8 col-md-9 text-center header-content">
            <h2 class="display-3 header-text text-light">OES Educational Resources.</h2>
            <span class="text-light">
              <strong>
                Educationalal Resources for Basic, Secondary, and University Courses.
              </strong>
            </span>
            <br>
            <span class="text-light">
              <strong>
                Are you out of school?
              </strong>
            </span>
              <div
              class="d-flex flex-column flex-sm-row justify-content-center mt-4"
              >
              <a href="https://applications.oes.com.ng/OESWebApp/" class="btn btn-sm-0 btn-white mx-2"
              >Log In</a
              >
              <a href="https://applications.oes.com.ng/OESWebApp/erregister.do" class="btn btn-sm-0 btn-primary mx-2">
              <span>Subscribe</span>
              </a>
            </div>
          </div>
        </div>
        </div>
      </section>

   

    <section class="mt-0">
      <div class="container">
        <div class="row mb-4 text-center">
          <div class="col">
            <h2 class="h1">Available Courses/Lessons</h2>
          </div>
        </div>
        
        <div class="row justify-content-center  col-md-12">
          <%  int i=0; 
          ClassroomLecture rolel=null;
          for (; it45.hasNext(); ){    
            i++;
             rolel = (ClassroomLecture)it45.next();
             //request.getSession().setAttribute("subject", rolel.getCourseGroupTab());

           %>
          <div class= "col-sm-3  card">
              <div class="contenedor">
                <div class="reproductor" data-id="<%=rolel.getSubjectvideo()%>"></div>
              </div> 
              <div class="flex price-logo items-center justify-between">
                <div><img src="https://er.oes.com.ng/img/oes logo.jpg" width="40" /></div>
                <div style="background-color: #08682d;"><b><font color="#ffffff" face="arial">₦3000</font></b></div>
              </div>       
           <br><font size="-1"><b><%=rolel.getSubject() %>:</b></font></b>
            <font size="-1"><a href="addshowlectureDetailaction.do?id=<%=rolel.getId() %>"></font>
              <font color="red"  size="-1"  ><p class="readmore" >TOPIC: <%=rolel.getSubjectTitle() %></p></font> <br/>
              <font size="-1"> </a>Class: <%=rolel.getClassLevel() %> </font><br/>
            <a href="enrolnow.do?acromyn=<%=rolel.getCourseGroupTab() %>" class="btn btn-primary">Enrol for Course</a><br/>
        <br/>
          </div>
          <!-- div> </div -->
          <% } %>        
        </div>
      </div>
    </section>

    <section class="bg-primary-3 text-light">
      <div class="container">
        <div class="row mb-4">
          <div class="col">
            <h3 class="h1">Explore Courses</h3>
          </div>
        </div>
  
        <div class="row justify-content-center">
          <div class="col-lg-3 col-md-6">
              <a class="card hover-shadow-sm" href="https://applications.oes.com.ng/OESWebApp/">
                <img src="https://er.oes.com.ng/img/basic.jpg" alt="Image" class="card-img-top">
                <div class="card-body d-flex flex-column">
                  <div class="d-flex">
                    <div class="ml-3 text-primary">
                      <div class="badge badge-primary mb-2">Basic School ER</div>
                      <h4 class="mb-2 text-dark">Fractions - Mathematics</h4>
                      <div>Find awesome way to master that Fractions. </div>
                    </div>
                  </div>
                </div>
              </a>
          </div>
  
          <div class="col-lg-3 col-md-6">
              <a class="card hover-shadow-sm" href="https://applications.oes.com.ng/OESWebApp/">
                <img src="https://er.oes.com.ng/img/secondary1.jpg" alt="Image" class="card-img-top">
                <div class="card-body d-flex flex-column">
                  <div class="d-flex">
                    <div class="ml-3 text-primary">
                      <div class="badge badge-primary mb-2">Secondary School ER</div>
                      <h4 class="mb-2 text-dark">Indicies & Logarithms</h4>
                      <div>Fundamental of Indicies and Logarithms, Start Here </div>
                    </div>
                  </div>
                </div>
              </a>
          </div>
  
          <div class="col-lg-3 col-md-6">
              <a class="card hover-shadow-sm" href="https://applications.oes.com.ng/OESWebApp/">
                <img src="https://er.oes.com.ng/img/university1.jpg" alt="Image" class="card-img-top">
                <div class="card-body d-flex flex-column">
                  <div class="d-flex">
                    <div class="ml-3 text-primary">
                      <div class="badge badge-primary mb-2">University ER</div>
                      <h4 class="mb-2 text-dark">Computer Interaction</h4>
                      <div>Finding more on Computer Interactions.</div>
                    </div>
                  </div>
                </div>
              </a>
          </div>
  
          <div class="col-lg-3 col-md-6">
              <a class="card hover-shadow-sm" href="https://applications.oes.com.ng/OESWebApp/">
                <img src="https://er.oes.com.ng/img/developer.jpg" alt="Image" class="card-img-top">
                <div class="card-body d-flex flex-column">
                  <div class="d-flex">
                    <div class="ml-3 text-primary">
                      <div class="badge badge-primary mb-2">Frontend Developer</div>
                      <h4 class="mb-2 text-dark">React Js</h4>
                      <div>React is also powerful, find out more on its Implmentation.</div>
                    </div>
                  </div>
                </div>
              </a>
          </div>
  
        </div>
      </div>
    </section>

    <footer class="pb-4 bg-primary-3 text-light" id="footer">
      <div class="container">
        <div class="row mb-5">
      
        </div>
        <div class="row justify-content-center mb-2">
          <div class="col-auto">
            <ul class="nav">
              <li class="nav-item">
                <a href="https://instagram.com/hremsoft" class="nav-link">
                  <img
                    class="icon"
                    src="img/instagram.svg"
                    alt="instagram social icon"
                    data-inject-svg
                  />
                </a>
              </li>
              <li class="nav-item">
                <a href="https://twitter.com/hremsoft" class="nav-link">
                  <img
                    class="icon"
                    src="img/twitter.svg"
                    alt="twitter social icon"
                    data-inject-svg
                  />
                </a>
              </li>
              <li class="nav-item">
                <a href="facebook.com" class="nav-link">
                  <img
                    class="icon"
                    src="img/facebook.svg"
                    alt="facebook social icon"
                    data-inject-svg
                  />
                </a>
              </li>
            </ul>
          </div>
        </div>
        <div class="row justify-content-center">
          <div class="col col-md-auto text-center">
            <small class="text-muted"
              >&copy;2023 @Hremsoft OES 
              <a href="https://oes.com.ng/index.php/privacy-policy/"
                >Privacy Policy</a
              >
            </small>
          </div>
        </div>
      </div>
    </footer>

    <!-- Required vendor scripts (Do not remove) -->
    <script type="text/javascript" src="js/jquery.min.js"></script>
    <script type="text/javascript" src="js/popper.min.js"></script>
    <script type="text/javascript" src="js/bootstrap.js"></script>

    <!-- Optional Vendor Scripts (Remove the plugin script here and comment initializer script out of index.js if site does not use that feature) -->

    <!-- AOS (Animate On Scroll - animates elements into view while scrolling down) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/aos.js"></script>
    <!-- Clipboard (copies content from browser into OS clipboard) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/clipboard.min.js"></script>
    <!-- Fancybox (handles image and video lightbox and galleries) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/jquery.fancybox.min.js"></script>
    <!-- Flatpickr (calendar/date/time picker UI) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/flatpickr.min.js"></script>
    <!-- Flickity (handles touch enabled carousels and sliders) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/flickity.pkgd.min.js"></script>
    <!-- Ion rangeSlider (flexible and pretty range slider elements) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/ion.rangeSlider.min.js"></script>
    <!-- Isotope (masonry layouts and filtering) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/isotope.pkgd.min.js"></script>
    <!-- jarallax (parallax effect and video backgrounds) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/jarallax.min.js"></script>
    <script type="text/javascript" src="https://er.oes.com.ng/js/jarallax-video.min.js"></script>
    <script type="text/javascript" src="https://er.oes.com.ng/js/jarallax-element.min.js"></script>
    <!-- jQuery Countdown (displays countdown text to a specified date) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/jquery.countdown.min.js"></script>
    <!-- jQuery smartWizard facilitates steppable wizard content -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/jquery.smartWizard.min.js"></script>
    <!-- Plyr (unified player for Video, Audio, Vimeo and Youtube) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/plyr.polyfilled.min.js"></script>
    <!-- Prism (displays formatted code boxes) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/prism.js"></script>
    <!-- ScrollMonitor (manages events for elements scrolling in and out of view) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/scrollMonitor.js"></script>
    <!-- Smooth scroll (animation to links in-page)-->
    <script
      type="text/javascript"
      src="https://er.oes.com.ng/js/smooth-scroll.polyfills.min.js"
    ></script>
    <!-- SVGInjector (replaces img tags with SVG code to allow easy inclusion of SVGs with the benefit of inheriting colors and styles)-->
    <script
      type="text/javascript"
      src="https://er.oes.com.ng/js/svg-injector.umd.production.js"
    ></script>
    <!-- TwitterFetcher (displays a feed of tweets from a specified account)-->
    <script type="text/javascript" src="https://er.oes.com.ng/js/twitterFetcher_min.js"></script>
    <!-- Typed text (animated typing effect)-->
    <script type="text/javascript" src="https://er.oes.com.ng/js/typed.min.js"></script>
    <!-- Required theme scripts (Do not remove) -->
    <script type="text/javascript" src="https://er.oes.com.ng/js/theme.js"></script>
    <!-- Removes page load animation when window is finished loading -->
    <script type="text/javascript">
      window.addEventListener("load", function () {
        document.querySelector("body").classList.add("loaded");
      });
    </script>
    <script>
      (function() {
          var v = document.getElementsByClassName("reproductor");
          for (var n = 0; n < v.length; n++) {
              var p = document.createElement("div");
              p.innerHTML = labnolThumb(v[n].dataset.id);
              p.onclick = labnolIframe;
              v[n].appendChild(p);
          }
      })();
      function labnolThumb(id) {
          return '<img class="imagen-previa" src="//i.ytimg.com/vi/' + id + '/hqdefault.jpg"><div class="youtube-play"></div>';
      }
      function labnolIframe() {
          var iframe = document.createElement("iframe");
          iframe.setAttribute("src", "//www.youtube.com/embed/" + this.parentNode.dataset.id + "?autoplay=1&autohide=2&border=0&wmode=opaque&enablejsapi=1&controls=0&showinfo=0");
          iframe.setAttribute("frameborder", "0");
          iframe.setAttribute("id", "youtube-iframe");
          this.parentNode.replaceChild(iframe, this);
      }
      </script>
      
  </body>
</html>

his.parentNode.replaceChild(iframe, this);
      }
      </script>
      
  
  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>

