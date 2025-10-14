<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Crear Encuesta Archivo.aspx.cs" Inherits="ISSSTESON_V2.Web_Forms.Crear_Encuesta_Archivo" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" class=" js flexbox flexboxlegacy canvas canvastext webgl no-touch geolocation postmessage websqldatabase indexeddb hashchange history draganddrop websockets rgba hsla multiplebgs backgroundsize borderimage borderradius boxshadow textshadow opacity cssanimations csscolumns cssgradients cssreflections csstransforms csstransforms3d csstransitions fontface generatedcontent video audio localstorage sessionstorage webworkers applicationcache svg inlinesvg smil svgclippaths">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Subir Archivo</title>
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

    <div class="box">
    <form id="form1" runat="server">

        <h4>Subir Encuesta</h4>

            <asp:FileUpload ID="FileUpload1" runat="server" Width="385px" CssClass="txts" onchange="javascript:try{submit();}catch(err){}"/>
            <br />
            <br />
            <asp:Label ID="lblEncuesta" runat="server" Text="Nombre:" CssClass="lbls"></asp:Label>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
            <asp:Label ID="Label1" runat="server" Text="Depto:" CssClass="lbls"></asp:Label>
            <br />
            <asp:TextBox ID="txtNombre" runat="server" Width="240px" CssClass="txts" ReadOnly="True"></asp:TextBox>
            <asp:DropDownList ID="cboDepto" runat="server" Width="240px" CssClass="cbos"></asp:DropDownList>
            <asp:Button ID="btnGuardar" runat="server" CssClass="btns" OnClientClick="return confirm('Desea guardar la encuesta creada?');" OnClick="btnGuardar_Click" Text="Guardar" Enabled="False"/>
            <br />
            <br />
            <asp:GridView ID="dgvPreguntas" runat="server" CssClass="dgvs" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="" ForeColor="#333333" GridLines="Horizontal" Height="141px" Width="797px" HorizontalAlign="Justify" ShowHeaderWhenEmpty="True">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:BoundField DataField="pregunta" HeaderText="Pregunta" SortExpression="Pregunta" />
                    <asp:BoundField DataField="respuesta #1" HeaderText="Respuesta #1" SortExpression="Respuesta #1" />
                    <asp:BoundField DataField="respuesta #2" HeaderText="Respuesta #2" SortExpression="Respuesta #2" />
                    <asp:BoundField DataField="respuesta #3" HeaderText="Respuesta #3" SortExpression="Respuesta #3" />
                    <asp:BoundField DataField="respuesta #4" HeaderText="Respuesta #4" SortExpression="Respuesta #4" />
                </Columns>
                <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                <SortedAscendingCellStyle BackColor="#FDF5AC" />
                <SortedAscendingHeaderStyle BackColor="#4D0000" />
                <SortedDescendingCellStyle BackColor="#FCF6C0" />
                <SortedDescendingHeaderStyle BackColor="#820000" />
            </asp:GridView>
            <br />
        
    </form>
    </div>
    <script src="../Scripts/jquery-3.5.1.js"></script>
    <script src="../Scripts/bootstrap.js"></script>
</body>
</html>
