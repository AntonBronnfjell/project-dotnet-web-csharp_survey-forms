<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Modificar.aspx.cs" Inherits="ISSSTESON_V2.Web_Forms.Modificar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" class=" js flexbox flexboxlegacy canvas canvastext webgl no-touch geolocation postmessage websqldatabase indexeddb hashchange history draganddrop websockets rgba hsla multiplebgs backgroundsize borderimage borderradius boxshadow textshadow opacity cssanimations csscolumns cssgradients cssreflections csstransforms csstransforms3d csstransitions fontface generatedcontent video audio localstorage sessionstorage webworkers applicationcache svg inlinesvg smil svgclippaths">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Modificar Encuesta</title>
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

        <h4>Modificar Encuestas</h4>

            <asp:Label ID="Label1" runat="server" Text="Encuesta:" CssClass="lbls"></asp:Label>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="Label2" runat="server" Text="No. de Folio:" CssClass="lbls"></asp:Label>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label9" runat="server" Text="Depto:" CssClass="lbls"></asp:Label>
            <br />
            <asp:DropDownList ID="cboEncuestas" runat="server" AutoPostBack="True" OnSelectedIndexChanged="cboEncuestas_SelectedIndexChanged" CssClass="cbos">
            </asp:DropDownList>
            &nbsp;
            <asp:TextBox ID="txtNoFolio" runat="server" TextMode="Number" AutoComplete="off" CssClass="txts" Width="140px"></asp:TextBox>
            &nbsp;&nbsp;
            <asp:DropDownList ID="cboDepto" runat="server" CssClass="cbos">
            </asp:DropDownList>
            <br />
            <br />
            <asp:Label ID="Label10" runat="server" Text="Nuevo Nombre:" CssClass="lbls"></asp:Label>
            <br />
            <asp:TextBox ID="txtNuevoNombre" runat="server" AutoComplete="off" CssClass="txts"></asp:TextBox>
            <asp:Button ID="btnModificarCabecera" runat="server" Text="Modificar" OnClientClick="return confirm('Desea modificar la encuesta?');" OnClick="btnModificarCabecera_Click" CssClass="btns" Enabled="False" />
            <asp:Button ID="btnEliminarCabecera" runat="server" Text="Eliminar" OnClientClick="return confirm('Desea eliminar la encuesta?');" OnClick="btnEliminarCabecera_Click" CssClass="btns" Enabled="False" />
            <br />
            <br />
            <asp:GridView ID="dgvPreguntas" runat="server" CssClass="dgvs" AutoGenerateColumns="False" CellPadding="4" HorizontalAlign="Justify" ForeColor="#333333" GridLines="Horizontal" OnRowCancelingEdit="dgvPreguntas_RowCancelingEdit" OnRowDeleting="dgvPreguntas_RowDeleting" OnRowEditing="dgvPreguntas_RowEditing" OnRowUpdating="dgvPreguntas_RowUpdating" ShowFooter="True" ShowHeaderWhenEmpty="True">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:TemplateField HeaderText="Pregunta" SortExpression="Pregunta">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditP" runat="server" Text='<%# Bind("pregunta") %>' AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </EditItemTemplate>
                        <FooterTemplate>
                            <asp:TextBox ID="txtNuevaP" runat="server" AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </FooterTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label11" runat="server" Text='<%# Bind("pregunta") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Respuesta #1" SortExpression="Respuesta #1">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditR1" runat="server" Text='<%# Bind("[respuesta #1]") %>' AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </EditItemTemplate>
                        <FooterTemplate>
                            <asp:TextBox ID="txtNR1" runat="server" AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </FooterTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label12" runat="server" Text='<%# Bind("[respuesta #1]") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Respuesta #2" SortExpression="Respuesta #2">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditR2" runat="server" Text='<%# Bind("[respuesta #2]") %>' AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </EditItemTemplate>
                        <FooterTemplate>
                            <asp:TextBox ID="txtNR2" runat="server" AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </FooterTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label13" runat="server" Text='<%# Bind("[respuesta #2]") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Respuesta #3" SortExpression="Respuesta #3">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditR3" runat="server" Text='<%# Bind("[respuesta #3]") %>' AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </EditItemTemplate>
                        <FooterTemplate>
                            <asp:TextBox ID="txtNR3" runat="server" AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </FooterTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label14" runat="server" Text='<%# Bind("[respuesta #3]") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Respuesta #4" SortExpression="Respuesta #4">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditR4" runat="server" Text='<%# Bind("[respuesta #4]") %>' AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </EditItemTemplate>
                        <FooterTemplate>
                            <asp:TextBox ID="txtNR4" runat="server" AutoComplete="off" CssClass="tdgvs"></asp:TextBox>
                        </FooterTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label15" runat="server" Text='<%# Bind("[respuesta #4]") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Opciones" SortExpression="opciones">
                        <EditItemTemplate>
                            <asp:LinkButton ID="LinkButton3" runat="server" CommandName="Update" OnClientClick="return confirm('Se modificará esta pregunta, desea proseguir?');">Listo</asp:LinkButton>
                            &nbsp;&nbsp;&nbsp;
                            <asp:LinkButton ID="LinkButton4" runat="server" CommandName="Cancel">Cancelar</asp:LinkButton>
                        </EditItemTemplate>
                        <FooterTemplate>
                            <asp:LinkButton ID="lblAgregar" runat="server" OnClick="lblAgregar_Click" ForeColor="White" style="text-align: center">Agregar</asp:LinkButton>
                        </FooterTemplate>
                        <ItemTemplate>
                            <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Edit">Editar</asp:LinkButton>
                            &nbsp;&nbsp;&nbsp;
                            <asp:LinkButton ID="LinkButton2" runat="server" CommandName="Delete" OnClientClick="return confirm('Se eliminará esta pregunta, desea proseguir?');">Eliminar</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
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
