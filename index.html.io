
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VIP Website Studio</title>
<style>
:root{
 --bg:#080b16;--panel:rgba(255,255,255,.07);
 --border:rgba(255,255,255,.13);
 --accent:#8b7cff;--text:#f5f5ff;
 --muted:#a5a8c0;
}
*{box-sizing:border-box}
body{
 margin:0;background:radial-gradient(circle at top,#24204b,#080b16 55%);
 color:var(--text);font-family:Arial,sans-serif;
 min-height:100vh;
}
button,input,select,textarea{font:inherit}
button{
 cursor:pointer;border:1px solid var(--border);
 color:white;background:rgba(255,255,255,.08);
 padding:10px 14px;border-radius:10px;
}
button:hover{background:rgba(139,124,255,.3)}
.primary{background:linear-gradient(120deg,#795bff,#b45cff)}
header{
 display:flex;align-items:center;justify-content:space-between;
 padding:15px 20px;border-bottom:1px solid var(--border);
 background:rgba(8,11,22,.8);backdrop-filter:blur(18px);
 position:sticky;top:0;z-index:10;gap:12px;flex-wrap:wrap;
}
.logo{font-size:20px;font-weight:800;letter-spacing:1px}
.logo span{color:#a99cff}
.toolbar{display:flex;gap:8px;flex-wrap:wrap}
.layout{
 display:grid;grid-template-columns:230px minmax(0,1fr) 250px;
 gap:14px;padding:14px;max-width:1700px;margin:auto;
}
.panel{
 background:var(--panel);border:1px solid var(--border);
 border-radius:17px;padding:15px;
 backdrop-filter:blur(20px);min-width:0;
}
h3{font-size:14px;margin:0 0 15px;color:#c5bbff}
.small{font-size:12px;color:var(--muted);line-height:1.6}
.menu{display:grid;gap:8px}
.menu button{text-align:left;width:100%}
.menu button.active{background:#5748a5}
.workspace{min-width:0}
.workspace-head{
 display:flex;justify-content:space-between;
 align-items:center;gap:8px;flex-wrap:wrap;margin-bottom:12px;
}
#preview{
 width:100%;height:650px;background:white;
 border:1px solid var(--border);border-radius:15px;
}
label{display:block;font-size:12px;color:var(--muted);margin:13px 0 6px}
input,select,textarea{
 width:100%;padding:11px;border-radius:9px;
 background:#101426;border:1px solid var(--border);
 color:white;outline:none;
}
textarea{min-height:100px;resize:vertical}
.field{margin-bottom:10px}
.actions{display:grid;grid-template-columns:1fr 1fr;gap:8px}
.full{width:100%;margin-top:8px}
.status{color:#91e8bb;font-size:12px;margin-top:10px}
#codeEditor{
 display:none;width:100%;height:650px;
 background:#080d1c;color:#b7ffda;
 font-family:monospace;font-size:13px;
}
#codeEditor.show{display:block}
.hidden{display:none!important}
.section-item{
 padding:10px;margin:7px 0;border:1px solid var(--border);
 border-radius:9px;display:flex;justify-content:space-between;
 align-items:center;gap:5px;font-size:13px;
}
footer{text-align:center;padding:20px;color:var(--muted);font-size:12px}
@media(max-width:950px){
 .layout{grid-template-columns:190px minmax(0,1fr)}
 .right-panel{grid-column:1/-1}
}
@media(max-width:650px){
 header{padding:12px}
 .layout{grid-template-columns:1fr;padding:9px}
 .left-panel,.right-panel{grid-column:1}
 #preview,#codeEditor{height:570px}
 .toolbar button{padding:8px;font-size:12px}
 .logo{font-size:17px}
}
</style>
</head>
<body>

<header>
 <div class="logo">✦ VIP <span>STUDIO</span></div>
 <div class="toolbar">
  <button onclick="newProject()">New</button>
  <button onclick="saveProject()">Save</button>
  <button onclick="downloadProject()" class="primary">Export HTML</button>
 </div>
</header>

<div class="layout">

<!-- LEFT SIDEBAR -->
<aside class="panel left-panel">
 <h3>DESIGN TOOLS</h3>
 <div class="menu">
  <button class="active" onclick="showTool('sections',this)">▦ Sections</button>
  <button onclick="showTool('design',this)">🎨 Design</button>
  <button onclick="showTool('gallery',this)">▧ Gallery</button>
  <button onclick="showTool('editor',this)">⌨ Code Editor</button>
  <button onclick="showTool('settings',this)">⚙ Settings</button>
 </div>

 <div id="sectionsTool">
  <h3 style="margin-top:25px">ADD ELEMENTS</h3>
  <div class="menu">
   <button onclick="addSection('hero')">＋ Hero Section</button>
   <button onclick="addSection('about')">＋ About Section</button>
   <button onclick="addSection('gallery')">＋ Photo Gallery</button>
   <button onclick="addSection('contact')">＋ Contact Section</button>
   <button onclick="addSection('footer')">＋ Footer</button>
  </div>
  <h3 style="margin-top:25px">PAGE ELEMENTS</h3>
  <div id="sectionList"></div>
 </div>

 <div id="designTool" class="hidden">
  <h3>DESIGN SETTINGS</h3>
  <label>Accent Color</label>
  <input type="color" id="accent" value="#785cff" onchange="updateDesign()">
  <label>Background Color</label>
  <input type="color" id="background" value="#101426" onchange="updateDesign()">
  <label>Font Family</label>
  <select id="font" onchange="updateDesign()">
   <option>Arial</option>
   <option>Georgia</option>
   <option>Verdana</option>
   <option>Trebuchet MS</option>
  </select>
  <label>Page Title</label>
  <input id="pageTitle" value="My Website" onchange="updateDesign()">
 </div>

 <div id="galleryTool" class="hidden">
  <h3>PHOTO MANAGER</h3>
  <label>Upload Images</label>
  <input type="file" id="images" accept="image/*" multiple>
  <button class="primary full" onclick="uploadImages()">Add to Gallery</button>
  <p class="small">Images are stored in your current browser project. Export your website to include them.</p>
  <div id="imageStatus" class="small"></div>
 </div>

 <div id="editorTool" class="hidden">
  <h3>HTML EDITOR</h3>
  <p class="small">Edit the complete website source code.</p>
  <button class="primary full" onclick="openCode()">Open Code Editor</button>
  <button class="full" onclick="applyCode()">Apply Code</button>
 </div>

 <div id="settingsTool" class="hidden">
  <h3>PROJECT SETTINGS</h3>
  <label>Project Name</label>
  <input id="projectName" value="VIP Website">
  <button class="full" onclick="saveProject()">Save Project</button>
  <button class="full" onclick="loadProject()">Load Saved Project</button>
  <button class="full" onclick="resetProject()">Reset Project</button>
 </div>
</aside>

<!-- MAIN WORKSPACE -->
<main class="panel workspace">
 <div class="workspace-head">
  <div>
   <b>Website Canvas</b>
   <div class="small">Design • Edit • Preview</div>
  </div>
  <div class="toolbar">
   <button onclick="setDevice('100%')">Desktop</button>
   <button onclick="setDevice('390px')">Mobile</button>
   <button onclick="refreshPreview()">↻</button>
  </div>
 </div>
 <iframe id="preview" title="Website Preview" sandbox="allow-scripts allow-forms"></iframe>
 <textarea id="codeEditor" spellcheck="false"></textarea>
 <div class="small" style="margin-top:10px">
  Preview updates when you apply your changes.
 </div>
</main>

<!-- RIGHT SIDEBAR -->
<aside class="panel right-panel">
 <h3>PROPERTIES</h3>
 <label>Website Heading</label>
 <input id="heading" value="Create Something Amazing">
 <label>Subtitle</label>
 <textarea id="subtitle">Build your dream website with VIP Website Studio.</textarea>
 <label>Button Text</label>
 <input id="buttonText" value="Explore More">
 <label>Button Link</label>
 <input id="buttonLink" value="#about">
 <button class="primary full" onclick="updateHero()">Apply Changes</button>

 <hr style="border-color:var(--border);margin:20px 0">
 <h3>PROJECT STATUS</h3>
 <div class="small">Editor: <b>Ready</b></div>
 <div class="small">Preview: <b>Live</b></div>
 <div class="small">Responsive: <b>Enabled</b></div>
 <div id="status" class="status">● All systems ready</div>

 <button class="full" onclick="refreshPreview()">Refresh Preview</button>
 <button class="full" onclick="downloadProject()">Download Website</button>
</aside>

</div>

<footer>VIP WEBSITE STUDIO · GLASS EDITION · 2026</footer>

<script>
const defaultHTML = `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>My Website</title>
<style>
*{box-sizing:border-box}
body{margin:0;font-family:Arial;background:#101426;color:white}
nav{padding:20px 8%;background:#171b30}
.hero{text-align:center;padding:100px 20px;background:linear-gradient(135deg,#30246b,#101426)}
h1{font-size:clamp(30px,6vw,58px)}
.btn{display:inline-block;padding:14px 25px;background:#785cff;color:white;border-radius:10px;text-decoration:none}
section{padding:65px 8%;text-align:center}
.gallery{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:15px}
.gallery img{width:100%;height:220px;object-fit:cover;border-radius:15px;cursor:pointer}
footer{padding:30px;text-align:center;background:#171b30}
</style>
</head>
<body>
<nav><b>MY WEBSITE</b></nav>
<div class="hero" id="home">
<h1>Create Something Amazing</h1>
<p>Build your dream website.</p>
<a class="btn" href="#about">Explore More</a>
</div>
<section id="about"><h2>About Us</h2><p>Welcome to my website.</p></section>
<section id="gallery"><h2>My Gallery</h2><div class="gallery"></div></section>
<section id="contact"><h2>Contact</h2><p>Get in touch with us.</p></section>
<footer>© 2026 My Website</footer>
</body>
</html>`;

let html = defaultHTML;
let deviceWidth = "100%";

function setStatus(message){
 document.getElementById("status").textContent="● "+message;
}

function refreshPreview(){
 document.getElementById("preview").srcdoc=html;
 setStatus("Preview updated");
}

function setDevice(width){
 deviceWidth=width;
 document.getElementById("preview").style.width=width;
 document.getElementById("preview").style.maxWidth="100%";
}

function showTool(name,button){
 document.querySelectorAll(
 "#sectionsTool,#designTool,#galleryTool,#editorTool,#settingsTool"
 ).forEach(x=>x.classList.add("hidden"));
 document.getElementById(name+"Tool").classList.remove("hidden");
 document.querySelectorAll(".menu button").forEach(x=>x.classList.remove("active"));
 if(button)button.classList.add("active");
}

function updateHero(){
 let doc=new DOMParser().parseFromString(html,"text/html");
 let h=doc.querySelector(".hero h1");
 let p=doc.querySelector(".hero p");
 let a=doc.querySelector(".hero .btn");
 if(h)h.textContent=document.getElementById("heading").value;
 if(p)p.textContent=document.getElementById("subtitle").value;
 if(a){
  a.textContent=document.getElementById("buttonText").value;
  a.href=document.getElementById("buttonLink").value;
 }
 html="<!DOCTYPE html>"+doc.documentElement.outerHTML;
 refreshPreview();
}

function updateDesign(){
 let doc=new DOMParser().parseFromString(html,"text/html");
 let accent=document.getElementById("accent").value;
 let bg=document.getElementById("background").value;
 let font=document.getElementById("font").value;
 let title=document.getElementById("pageTitle").value;
 doc.title=title;
 let style=doc.createElement("style");
 style.textContent=`
 body{font-family:${font}}
 .btn{background:${accent}}
 body{background:${bg}}
 `;
 doc.head.appendChild(style);
 html="<!DOCTYPE html>"+doc.documentElement.outerHTML;
 refreshPreview();
}

function addSection(type){
 let doc=new DOMParser().parseFromString(html,"text/html");
 let section=doc.createElement("section");
 section.id=type+"-"+Date.now();

 const content={
 hero:"<h1>New Hero Section</h1><p>Welcome to my website</p>",
 about:"<h2>About Me</h2><p>Write something about yourself.</p>",
 gallery:"<h2>My Gallery</h2><div class='gallery'></div>",
 contact:"<h2>Contact Me</h2><p>Get in touch.</p>",
 footer:"<h2>Thank You</h2><p>© 2026 My Website</p>"
 };
 section.innerHTML=content[type]||"<h2>New Section</h2>";
 let footer=doc.querySelector("footer");
 if(type==="footer"&&footer)footer.before(section);
 else if(footer)footer.before(section);
 else doc.body.appendChild(section);

 html="<!DOCTYPE html>"+doc.documentElement.outerHTML;
 refreshPreview();
 renderSections();
}

function renderSections(){
 let doc=new DOMParser().parseFromString(html,"text/html");
 let sections=[...doc.body.children].filter(
 x=>["SECTION","DIV","FOOTER"].includes(x.tagName)
 );
 document.getElementById("sectionList").innerHTML="";
 sections.forEach((s,i)=>{
  let item=document.createElement("div");
  item.className="section-item";
  let name=document.createElement("span");
  name.textContent=s.tagName+" "+(s.id||i+1);
  let del=document.createElement("button");
  del.textContent="×";
  del.onclick=()=>deleteSection(s.id);
  item.append(name,del);
  document.getElementById("sectionList").appendChild(item);
 });
}

function deleteSection(id){
 if(!id||!confirm("Delete this section?"))return;
 let doc=new DOMParser().parseFromString(html,"text/html");
 let el=doc.getElementById(id);
 if(el)el.remove();
 html="<!DOCTYPE html>"+doc.documentElement.outerHTML;
 refreshPreview();
 renderSections();
}

function uploadImages(){
 const files=[...document.getElementById("images").files];
 if(!files.length){alert("Please select images first.");return;}
 let doc=new DOMParser().parseFromString(html,"text/html");
 let gallery=doc.querySelector(".gallery");
 if(!gallery){
  let section=doc.createElement("section");
  section.id="gallery";
  section.innerHTML="<h2>My Gallery</h2><div class='gallery'></div>";
  doc.body.appendChild(section);
  gallery=section.querySelector(".gallery");
 }
 let count=0;
 files.forEach(file=>{
  if(!file.type.startsWith("image/"))return;
  let reader=new FileReader();
  reader.onload=e=>{
   let img=doc.createElement("img");
   img.src=e.target.result;
   img.alt=file.name;
   img.onclick=()=>{
    let w=window.open();
    if(w){
     let image=w.document.createElement("img");
     image.src=img.src;
     image.style="max-width:100%;max-height:95vh;display:block;margin:auto";
     w.document.body.style="margin:0;background:#111";
     w.document.body.appendChild(image);
    }
   };
   gallery.appendChild(img);
   count++;
   if(count===files.length || count>0){
    html="<!DOCTYPE html>"+doc.documentElement.outerHTML;
    refreshPreview();
    document.getElementById("imageStatus").textContent=
     count+" image(s) added.";
   }
  };
  reader.readAsDataURL(file);
 });
}

function openCode(){
 document.getElementById("preview").classList.add("hidden");
 let editor=document.getElementById("codeEditor");
 editor.classList.add("show");
 editor.value=html;
}

function applyCode(){
 let editor=document.getElementById("codeEditor");
 if(!editor.classList.contains("show"))return;
 if(!editor.value.toLowerCase().includes("<html")){
  alert("Please enter valid HTML.");
  return;
 }
 html=editor.value;
 editor.classList.remove("show");
 document.getElementById("preview").classList.remove("hidden");
 refreshPreview();
 renderSections();
}

function saveProject(){
 localStorage.setItem("vipStudioProject",html);
 localStorage.setItem("vipStudioName",
 document.getElementById("projectName").value);
 setStatus("Project saved on this device");
}

function loadProject(){
 let saved=localStorage.getItem("vipStudioProject");
 if(!saved){alert("No saved project found.");return;}
 html=saved;
 document.getElementById("projectName").value=
 localStorage.getItem("vipStudioName")||"VIP Website";
 refreshPreview();
 renderSections();
}

function downloadProject(){
 let blob=new Blob([html],{type:"text/html;charset=utf-8"});
 let url=URL.createObjectURL(blob);
 let a=document.createElement("a");
 a.href=url;
 a.download="my-website.html";
 a.click();
 URL.revokeObjectURL(url);
 setStatus("Website exported");
}

function newProject(){
 if(!confirm("Start a new project? Unsaved changes will be lost."))return;
 html=defaultHTML;
 refreshPreview();
 renderSections();
}

function resetProject(){
 newProject();
}

refreshPreview();
renderSections();
</script>
</body>
</html>
