<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Capturar Encuesta.aspx.cs" Inherits="ISSSTESON_V2.Web_Forms.Capturar_Encuesta" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" class=" js flexbox flexboxlegacy canvas canvastext webgl no-touch geolocation postmessage websqldatabase indexeddb hashchange history draganddrop websockets rgba hsla multiplebgs backgroundsize borderimage borderradius boxshadow textshadow opacity cssanimations csscolumns cssgradients cssreflections csstransforms csstransforms3d csstransitions fontface generatedcontent video audio localstorage sessionstorage webworkers applicationcache svg inlinesvg smil svgclippaths">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Capturar Encuesta</title>
    <link href="../Content/bootstrap.css" rel="stylesheet">
    <link href="../Content/site.css" rel="stylesheet">
    <script src="../Scripts/modernizr-2.8.3.js"></script>
    <link rel="shortcut icon" type="image/x-icon" href="../Scripts/src/Logo.ico" />
    <link rel="stylesheet" type="text/css" href="../Scripts/src/css WF/webForms.css" />
    <link rel="stylesheet" type="text/css" href="../Scripts/src/css WF/menu.css" />

    <script type ="text/javascript"> function error(mensaje) { alert(mensaje); } </script>
    <script language="javascript" type="text/javascript">
        function confirmacion(mensaje) {
            var seleccion = confirm(mensaje);
            return seleccion;
        }
    </script>
</head>
<body>

   <div class="w3-card-2 topnav notranslate" id="topnav" style="position: fixed; top: 0px;">
        <div style="overflow:auto;">
            <nav class="navbar bg-ISSS navbar-dark navbar-expand-sm fixed-top">
                <a class="navbar-brand" href="javascript:void(0)">
                    <img src="../Scripts/src/logo.png" alt="logo" style="width:40px;margin-top:-5px">
                </a>
                <!-- Links -->
                <div class="collapse navbar-collapse" id="navb">
                    <ul class="navbar-nav mr-auto">
                        <li class="nav-item">
                            <a class="nav-link active" href="#">Principal</a>
                        </li>

                        <li class="nav-item dropdown active">
                            <a class="nav-link dropdown-toggle" href="#" id="navbardrop" data-toggle="dropdown">
                                Encuestas
                            </a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="Crear Encuesta.aspx">Crear encuesta</a>
                                <a class="dropdown-item" href="Crear Encuesta Archivo.aspx">Subir encuesta</a>
                                <a class="dropdown-item" href="Modificar.aspx">Modificar encuesta</a>
                            </div>
                        </li>

                        <li class="nav-item dropdown active">
                            <a class="nav-link dropdown-toggle" href="#" id="navbardrop" data-toggle="dropdown">
                                Administración
                            </a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="../User/Index">Usuarios</a>
                                <a class="dropdown-item" href="../Departamentos/Index">Departamentos</a>
                                <a class="dropdown-item" href="../Roles/Index">Roles</a>
                            </div>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active " href="../Reports/Initial">Reportes</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active " href="Capturar Encuesta.aspx">Capturar Encuesta</a>
                        </li>
                    </ul>
                    <ul class="navbar-nav form-inline my-2 my-lg-0">
                        <li class="nav-item ">
                            <a class="nav-link active " href="../Log/LogIn">Log Out</a>
                        </li>
                    </ul>
                </div>
            </nav>
        </div>

    </div> 

    <div class ="box">
        <form id="form1" runat="server">

            <h4>Capturar Encuesta</h4>

                <asp:Label ID="lblEncuesta" runat="server" Text="Encuesta:" CssClass="lbls"></asp:Label>
                <br />
                <asp:DropDownList ID="cboEncuestas" runat="server" AutoPostBack="True" OnSelectedIndexChanged="cboEncuestas_SelectedIndexChanged" CssClass="cbos">
                </asp:DropDownList>
                <br />
                <asp:Label ID="lblPregTot" runat="server" Text="Preguntas Totales" CssClass="lbls" ></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblPregAct" runat="server" Text="Pregunta Actual" CssClass="lbls"></asp:Label>
                <br />
                <br />
                <asp:RadioButton ID="radResp1" CssClass="rads" runat="server" AutoPostBack="True" GroupName="Respuestas" OnCheckedChanged="radResp1_CheckedChanged" Text="Respuesta #1" />
                <br />
                <asp:RadioButton ID="radResp2" CssClass="rads" runat="server" AutoPostBack="True" GroupName="Respuestas" OnCheckedChanged="radResp1_CheckedChanged" Text="Respuesta #2" />
                <br />
                <asp:RadioButton ID="radResp3" CssClass="rads" runat="server" AutoPostBack="True" GroupName="Respuestas" OnCheckedChanged="radResp1_CheckedChanged" Text="Respuesta #3" />
                <br />
                <asp:RadioButton ID="radResp4" CssClass="rads" runat="server" AutoPostBack="True" GroupName="Respuestas" OnCheckedChanged="radResp1_CheckedChanged" Text="Respuesta #4" />
                <br />
                <br />
                <asp:Button ID="btnAnterior" CssClass="btns" runat="server" Enabled="False" OnClick="btnAnterior_Click" Text="&lt;&lt;" />
                <asp:Button ID="btnCapturar" CssClass="btns" runat="server" Enabled="False" OnClientClick="return confirm('Dar encuesta por terminada?');" OnClick="btnCapturar_Click" Text="Capturar" />
                <asp:Button ID="btnSiguiente" CssClass="btns" runat="server" Enabled="False" OnClick="btnSiguiente_Click" Text="&gt;&gt;" />
        </form>
    </div>
    <script src="../Scripts/jquery-3.5.1.js"></script>
    <script src="../Scripts/bootstrap.js"></script>
</body>
</html>
