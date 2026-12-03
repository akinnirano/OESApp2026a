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



 

 
function showClass1(){


var subj = document.getElementById('umesubject3').value;


if(subj == 'Mathematics1'){
show(subj);hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Geography1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Geography2');hide('Literature2');hide('Agriculture2');hide('Mathematics3');hide('Civic2');hide('Computer2');hide('Government2');
hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3'); hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'English1'){
show(subj);hide('Mathematics1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3'); hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Chemistry1'){

show(subj);hide('Mathematics1');hide('English1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography3');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography3');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3'); hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Physics1'){
show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Biology1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Economics1'){
show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Commerce1'){
show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Literature2');hide('Civic2');hide('Geography2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Government2');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Literature3');hide('Civic3');hide('Geography3');hide('Computer3');hide('Government3');
}
if(subj == 'History1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');hide('Government3');

}
if(subj == 'Geography1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Literature2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Literature3');hide('Civic3');hide('Computer3');hide('Government3');

}
if(subj == 'Literature1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Geography1');hide('History1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'Agriculture1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Geography1');hide('Literature1');hide('History1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}
if(subj == 'Civic1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Literature1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'Computer1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'Government1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Computer1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

  }

function showClass2(){


var subj = document.getElementById('umesubject4').value;

if(subj == 'Mathematics2'){

show(subj);hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics1');hide('English2');hide('Chemistry2');hide('Government1');

hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Government2');

hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'English2'){

show(subj);hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English1');hide('Chemistry2');hide('Government1');

hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('Government2');hide('Government3');

hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Chemistry2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry1');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Physics2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Biology2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Economics2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Commerce2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}
if(subj == 'History2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');

}
if(subj == 'Geography2'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Geography1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('Literature2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography1');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('Geography3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Literature2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature1');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Agriculture2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture1');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Civic2'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Geography1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Literature1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic1');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Computer2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Geography1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Geography2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer1');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Geography3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Government2'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Computer1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government1');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}


  }

function showClass3(){


var subj = document.getElementById('umesubject3').value;


if(subj == 'Mathematics3'){

show(subj);hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics1');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics2');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'English3'){

show(subj);hide('Mathematics1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English1');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English2');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Chemistry3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry2');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Physics3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics2');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Biology3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology2');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Economics3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics2');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Commerce3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce2');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'History3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History2');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');

}

if(subj == 'Literature3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature1');hide('Agriculture3');hide('Civic3');hide('Computer3');

}

if(subj == 'Agriculture3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Computer3');

}

if(subj == 'Civic3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature1');hide('Agriculture3');hide('Literature3');hide('Computer3');

}
 
if(subj == 'Computer3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Agriculture3');

}
if(subj == 'Government3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Computer3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Agriculture3');

}

if(subj == 'Geography3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Government3');hide('Government1');hide('Government2');hide('Computer3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Agriculture3');

}

  }


 
function validateFormOnSubmit(theForm) {

document.forms[0].action = "specifyquestions.do?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {
                          

                    if (document.getElementById ("umesubject1").value  == ""){
                         alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                   document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[1].action = "specifyquestions1.do?method=execute"
document.forms[1].submit(); 
}
return true;
}

function copySub2() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[2].action = "specifyquestions2.do?method=execute"
document.forms[2].submit(); 
}
return true;
}function copySub3() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[3].action = "specifyquestions3.do?method=execute"
document.forms[3].submit(); 
}
return true;
}function copySub4() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[4].action = "specifyquestions4.do?method=execute"
document.forms[4].submit(); 
}
return true;
}function copySub5() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[5].action = "specifyquestions5.do?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[6].action = "specifyquestions6.do?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[7].action = "specifyquestions7.do?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[8].action = "specifyquestions8.do?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[9].action = "specifyquestions9.do?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[10].action = "specifyquestions10.do?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {
                             alert( "in the right method");

                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                             alert( "in the right method "+document.getElementById ("umesubject4").value);

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                                                alert( "in the right method "+document.getElementById ("queryType3").value);

document.forms[11].action = "specifyquestions11.do?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[12].action = "specifyquestions12.do?method=execute"
document.forms[12].submit(); 
}
return true;
}
function copySub13() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[13].action = "specifyquestions13?method=execute"
document.forms[13].submit(); 
}return true;
}

function copySub14() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject4").value;
                    
document.forms[14].action = "sortquestions.do?method=execute"
document.forms[14].submit(); 
}return true;
}


function copySub15() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[15].action = "specifyquestions15.do?method=execute"
document.forms[15].submit(); 
}return true;
}

function copySub16() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[16].action = "specifyquestions16.do?method=execute"
document.forms[16].submit(); 
}return true;
}

function copySub17() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[17].action = "specifyquestions17.do?method=execute"
document.forms[17].submit(); 
}return true;
}

function copySub18() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[18].action = "specifyquestions18.do?method=execute"
document.forms[18].submit(); 
}return true;
}

function copySub19() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[19].action = "specifyquestions19.do?method=execute"
document.forms[19].submit(); 
}return true;
}
function copySub20() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[20].action = "specifyquestions20.do?method=execute"
document.forms[20].submit(); 
}return true;
}
function copySub21() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[21].action = "specifyquestions21.do?method=execute"
document.forms[21].submit(); 
}return true;
}

function copySub22() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[22].action = "specifyquestions22.do?method=execute"
document.forms[22].submit(); 
}return true;
}

function copySub23() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[23].action = "specifyquestions22.do?method=execute"
document.forms[23].submit(); 
}return true;
}

function copySub24() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[24].action = "specifyquestions22.do?method=execute"
document.forms[24].submit(); 
}return true;
}

function copySub25() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[25].action = "specifyquestions22.do?method=execute"
document.forms[25].submit(); 
}return true;
}

function copySub26() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[26].action = "specifyquestions22.do?method=execute"
document.forms[26].submit(); 
}return true;
}


function copySub27() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[27].action = "specifyquestions22.do?method=execute"
document.forms[27].submit(); 
}return true;
}

function copySub28() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[28].action = "specifyquestions22.do?method=execute"
document.forms[28].submit(); 
}return true;
}

function copySub29() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[29].action = "specifyquestions22.do?method=execute"
document.forms[29].submit(); 
}return true;
}

function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[30].action = "specifyquestions22.do?method=execute"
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
        videos[i].style.backgroundImage = 'url(https://i.ytimg.com/vi/' + videos[i].id + '/sddefault.jpg)';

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

//$(document).ready(function(){
    // the "href" attribute of .modal-trigger must specify the modal ID that wants to be triggered
 //   $('.modal-trigger').leanModal();
//  });