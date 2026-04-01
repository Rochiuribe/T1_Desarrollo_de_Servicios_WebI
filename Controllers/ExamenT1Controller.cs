using Microsoft.AspNetCore.Mvc;
using System.Data;
using System.Data.SqlClient;
using DSW1_T1_URIBE_ROSA.Models;

namespace DSW1_T1_URIBE_ROSA.Controllers
{
    public class ExamenT1Controller : Controller
    {
        private readonly string cadena;

        public ExamenT1Controller(IConfiguration configuration)
        {
            cadena = configuration.GetConnectionString("cadenaSQL")!;
        }

        // Lógica para obtener el historial de ventas filtrado por año

        IEnumerable<VentasAnio> ListarVentasAnio(int year)
        {
            List<VentasAnio> lista = new List<VentasAnio>();
            using (SqlConnection cn = new SqlConnection(cadena))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("sp_ListarVentasAnio", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@year", year);
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    lista.Add(new VentasAnio
                    {
                        num_vta = dr["num_vta"].ToString()!,
                        fec_vta = (DateTime)dr["fec_vta"],
                        nom_cli = dr["nom_cli"].ToString()!,
                        nom_ven = dr["nom_ven"].ToString()!,
                        tot_vta = (decimal)dr["tot_vta"]
                    });
                }
                dr.Close();
            }
            return lista;
        }

        public IActionResult VentasPorAnio(int year = 0, int page = 1)
        {
            if (year == 0) year = DateTime.Now.Year;

            int pageSize = 10;
            var todasLasVentas = ListarVentasAnio(year).ToList();
            int totalRegistros = todasLasVentas.Count;
            int totalPaginas = (int)Math.Ceiling((double)totalRegistros / pageSize);

            var ventasPaginadas = todasLasVentas
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToList();

            ViewBag.Year = year;
            ViewBag.PaginaActual = page;
            ViewBag.TotalPaginas = totalPaginas;
            ViewBag.TotalRegistros = totalRegistros;

            return View(ventasPaginadas);
        }

        // Módulos de registro y gestión de nuevos artículos en inventario

        IEnumerable<Categoria> ListarCategorias()
        {
            List<Categoria> lista = new List<Categoria>();
            using (SqlConnection cn = new SqlConnection(cadena))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("sp_ListarCategorias", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    lista.Add(new Categoria
                    {
                        cod_cat = (int)dr["cod_cat"],
                        nom_cat = dr["nom_cat"].ToString()!
                    });
                }
                dr.Close();
            }
            return lista;
        }

        IEnumerable<Articulos> ListarArticulos()
        {
            List<Articulos> lista = new List<Articulos>();
            using (SqlConnection cn = new SqlConnection(cadena))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("sp_ListarArticulos", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    lista.Add(new Articulos
                    {
                        cod_art = dr["cod_art"].ToString()!.Trim(),
                        nom_art = dr["nom_art"].ToString()!,
                        uni_med = dr["uni_med"].ToString()!,
                        pre_art = (decimal)dr["pre_art"],
                        stk_art = (int)dr["stk_art"],
                        cod_cat = (int)dr["cod_cat"],
                        nom_cat = dr["nom_cat"].ToString()
                    });
                }
                dr.Close();
            }
            return lista;
        }

        string InsertarArticulo(Articulos art)
        {
            string mensaje = "";
            using (SqlConnection cn = new SqlConnection(cadena))
            {
                try
                {
                    cn.Open();
                    SqlCommand cmd = new SqlCommand("sp_InsertarArticulo", cn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@cod_art", art.cod_art);
                    cmd.Parameters.AddWithValue("@nom_art", art.nom_art);
                    cmd.Parameters.AddWithValue("@uni_med", art.uni_med);
                    cmd.Parameters.AddWithValue("@pre_art", art.pre_art);
                    cmd.Parameters.AddWithValue("@stk_art", art.stk_art);
                    cmd.Parameters.AddWithValue("@cod_cat", art.cod_cat);
                    cmd.ExecuteNonQuery();
                    mensaje = "Articulo registrado correctamente";
                }
                catch (Exception ex)
                {
                    mensaje = "Error: " + ex.Message;
                }
            }
            return mensaje;
        }

        public IActionResult Agregar()
        {
            ViewBag.Categorias = ListarCategorias();
            ViewBag.Articulos = ListarArticulos();
            return View();
        }

        [HttpPost]
        public IActionResult Agregar(Articulos art)
        {
            ViewBag.Mensaje = InsertarArticulo(art);
            ViewBag.Categorias = ListarCategorias();
            ViewBag.Articulos = ListarArticulos();
            return View();
        }
    }
}
