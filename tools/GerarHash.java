import util.SenhaUtil;
public class GerarHash {
 public static void main(String[] args) {
  var c = System.console();
  if (c == null) throw new IllegalStateException("Use um terminal interativo");
  char[] senha = c.readPassword("Senha do administrador: ");
  try { System.out.println(SenhaUtil.gerarHash(new String(senha))); } finally { java.util.Arrays.fill(senha, '\0'); }
 }
}
