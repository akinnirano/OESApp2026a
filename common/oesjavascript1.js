 
 

function show(id)  
{  
     if (document.getElementById(id).style.display == 'none')  
     {  
          document.getElementById(id).style.display = '';  

     }  
}
function checkoption(y)  
{  
		  document.getElementById('y').checked = true;
    
}
function dcheckoption(y)  
{  
		  document.getElementById('y').checked = false;
    
}  


  
function hide(id)  
{  
          document.getElementById(id).style.display = 'none';  

  
}  


function showDiv2(){

var subj1 = document.getElementById('umeclass').value;
alert("subj1 "+subj1);

if(subj1 == 'Nur'){

show(subj1);hide('Pri1');hide('Pri2');hide('Pri3');

}

if(subj1 == 'Pri1'){

show(subj1);hide('Nur');hide('Pri2');hide('Pri3');

}

if(subj1 == 'Pri2'){

show(subj1);hide('Pri1');hide('Pri3');hide('Nur');

}
if(subj1 == 'Pri3'){

show(subj1);hide('Pri1');hide('Pri2');hide('Nur');

}



} 


$(document).ready(function() {
    $('select').material_select();
     $('#umesubject1').on('change', function(e) {



var subj = $(this).val();
if(subj == 'Mathematics1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'English1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Biology1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Economics1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Commerce1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}
if(subj == 'History1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');

}


  });
});

$(document).ready(function() {
    $('select').material_select();
     $('#umesubject4').on('change', function(e) {



var subj = $(this).val();
if(subj == 'Mathematics2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics1');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'English2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English1');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry1');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Biology2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Economics2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Commerce2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}
if(subj == 'History2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');

}

 });
});

$(document).ready(function() {
    $('select').material_select();
     $('#umesubject3').on('change', function(e) {



var subj = $(this).val();

if(subj == 'Mathematics3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics1');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics2');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'English3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English1');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English2');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry1');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry2');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics2');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Biology3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology2');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Economics3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics2');hide('Commerce3');hide('History3');
}

if(subj == 'Commerce3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce2');hide('History3');
}
if(subj == 'History3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History2');

}

 });
});


$(document).ready(function() {
    $('select').material_select();
     $('#umesubject').on('change', function(e) {



var subj = $(this).val();

if(subj == 'Mathematics'){

show(subj);hide('English');hide('Physics');hide('Chemistry');hide('Mathematics1');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');

}


if(subj == 'English'){

show(subj);hide('Mathematics');hide('Physics');hide('Chemistry');hide('Mathematics1');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry'){

show(subj);hide('English');hide('Mathematics');hide('Physics');
hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');
hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}



 });
});


 
function validateFormOnSubmit(theForm) {

document.forms[0].action = "/oelearnings/portlet_action/oelearnings/specifyquestions?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {


                    if (document.getElementById ("umesubject").value  == ""){
                         alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[1].action = "/oelearnings/portlet_action/oelearnings/specifyquestions1?method=execute"
document.forms[1].submit(); 
}
return true;
}

function copySub2() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[2].action = "/oelearnings/portlet_action/oelearnings/specifyquestions2?method=execute"
document.forms[2].submit(); 
}
return true;
}function copySub3() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[3].action = "/oelearnings/portlet_action/oelearnings/specifyquestions3?method=execute"
document.forms[3].submit(); 
}
return true;
}function copySub4() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[4].action = "/oelearnings/portlet_action/oelearnings/specifyquestions4?method=execute"
document.forms[4].submit(); 
}
return true;
}function copySub5() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[5].action = "/oelearnings/portlet_action/oelearnings/specifyquestions5?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[6].action = "/oelearnings/portlet_action/oelearnings/specifyquestions6?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[7].action = "/oelearnings/portlet_action/oelearnings/specifyquestions7?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[8].action = "/oelearnings/portlet_action/oelearnings/specifyquestions8?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[9].action = "/oelearnings/portlet_action/oelearnings/specifyquestions9?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[10].action = "/oelearnings/portlet_action/oelearnings/specifyquestions10?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[11].action = "/oelearnings/portlet_action/oelearnings/specifyquestions11?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[12].action = "/oelearnings/portlet_action/oelearnings/specifyquestions12?method=execute"
document.forms[12].submit(); 
}
return true;
}
function copySub13() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[13].action = "/oelearnings/portlet_action/oelearnings/specifyquestions13?method=execute"
document.forms[13].submit(); 
}return true;
}
function copySub14() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject4").value;
                    
document.forms[14].action = "/oelearnings/portlet_action/oelearnings/sortquestions?method=execute"
document.forms[14].submit(); 
}return true;
}
function copySub15() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[15].action = "/oelearnings/portlet_action/oelearnings/specifyquestions15?method=execute"
document.forms[15].submit(); 
}return true;
}

function copySub16() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[16].action = "/oelearnings/portlet_action/oelearnings/specifyquestions16?method=execute"
document.forms[16].submit(); 
}return true;
}

function copySub17() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[17].action = "/oelearnings/portlet_action/oelearnings/specifyquestions17?method=execute"
document.forms[17].submit(); 
}return true;
}

function copySub18() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[18].action = "/oelearnings/portlet_action/oelearnings/specifyquestions18?method=execute"
document.forms[18].submit(); 
}return true;
}

function copySub19() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[19].action = "/oelearnings/portlet_action/oelearnings/specifyquestions19?method=execute"
document.forms[19].submit(); 
}return true;
}
function copySub20() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[20].action = "/oelearnings/portlet_action/oelearnings/specifyquestions20?method=execute"
document.forms[20].submit(); 
}return true;
}
function copySub21() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[21].action = "/oelearnings/portlet_action/oelearnings/specifyquestions21?method=execute"
document.forms[21].submit(); 
}return true;
}

function copySub22() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[22].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[22].submit(); 
}return true;
}

function copySub23() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[23].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[23].submit(); 
}return true;
}

function copySub24() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[24].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[24].submit(); 
}return true;
}

function copySub25() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[25].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[25].submit(); 
}return true;
}

function copySub26() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[26].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[26].submit(); 
}return true;
}


function copySub27() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[27].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[27].submit(); 
}return true;
}

function copySub28() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[28].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[28].submit(); 
}return true;
}



function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[29].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[29].submit(); 
}return true;
}

function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[30].action = "/oelearnings/portlet_action/oelearnings/specifyquestions22?method=execute"
document.forms[30].submit(); 
}return true;
}




 




"use strict";
function r(f){/in/.test(document.readyState)?setTimeout('r('+f+')',9):f()}
r(function(){
    if(!document.getElementsByClassName) {
        // IE8 support
        var getElementsByClassName = function(node, classname) {
            var a = [];
            var re = new RegExp('(^| )'+classname+'( |$)');
            var els = node.getElementsByTagName("*");
            for(var i=0,j=els.length; i<j; i++)
                if(re.test(els[i].className))a.push(els[i]);
            return a;
        }
        var videos = getElementsByClassName(document.body,"youtube");
    }
    else {
        var videos = document.getElementsByClassName("youtube");
    }

    var nb_videos = videos.length; 
    for (var i=0; i<nb_videos; i++) {
        // Based on the YouTube ID, we can easily find the thumbnail image
        videos[i].style.backgroundImage = 'url(http://i.ytimg.com/vi/' + videos[i].id + '/sddefault.jpg)';

        // Overlay the Play icon to make it look like a video player
        var play = document.createElement("div");
        play.setAttribute("class","play");
        videos[i].appendChild(play);

        videos[i].onclick = function() {
            // Create an iFrame with autoplay set to true
            var iframe = document.createElement("iframe");
            var iframe_url = "https://www.youtube.com/embed/" + this.id + "?autoplay=1&autohide=1&rel=0";
            if (this.getAttribute("data-params")) iframe_url+='&'+this.getAttribute("data-params");
            iframe.setAttribute("src",iframe_url);
            iframe.setAttribute("frameborder",'0');

            // The height and width of the iFrame should be the same as parent
            iframe.style.width  = this.style.width;
            iframe.style.height = this.style.height;

            // Replace the YouTube thumbnail with YouTube Player
            this.parentNode.replaceChild(iframe, this);
        }
    }
});

$(document).ready(function(){
    // the "href" attribute of .modal-trigger must specify the modal ID that wants to be triggered
    $('.modal-trigger').leanModal();
  });