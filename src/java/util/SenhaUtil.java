
package util;

import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class SenhaUtil {

    private static final int ITERACOES = 210000;
    private static final int TAMANHO_SALT = 16;
    private static final int TAMANHO_HASH = 256;

    public static String gerarHash(String senha) {

        byte[] salt = new byte[TAMANHO_SALT];
        new SecureRandom().nextBytes(salt);

        byte[] hash = calcularHash(senha.toCharArray(), salt);

        return "PBKDF2$" + ITERACOES + "$"
                + Base64.getEncoder().encodeToString(salt)
                + "$"
                + Base64.getEncoder().encodeToString(hash);
    }

    public static boolean verificarSenha(
            String senha,
            String senhaArmazenada) {

        try {
            String[] partes = senhaArmazenada.split("\\$");

            if (partes.length != 4
                    || !"PBKDF2".equals(partes[0])) {
                return false;
            }

            int iteracoes = Integer.parseInt(partes[1]);

            if (iteracoes < 1 || iteracoes > 1000000) {
                return false;
            }

            byte[] salt = Base64.getDecoder().decode(partes[2]);
            byte[] hashOriginal = Base64.getDecoder().decode(partes[3]);

            byte[] hashInformado = calcularHash(
                    senha.toCharArray(),
                    salt,
                    iteracoes
            );

            return MessageDigest.isEqual(
                    hashOriginal,
                    hashInformado
            );

        } catch (Exception e) {
            return false;
        }
    }

    private static byte[] calcularHash(
            char[] senha,
            byte[] salt) {

        return calcularHash(senha, salt, ITERACOES);
    }

    private static byte[] calcularHash(
            char[] senha,
            byte[] salt,
            int iteracoes) {

        PBEKeySpec spec = new PBEKeySpec(
                senha,
                salt,
                iteracoes,
                TAMANHO_HASH
        );

        try {
            SecretKeyFactory factory =
                    SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

            return factory.generateSecret(spec).getEncoded();

        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(
                    "Não foi possível proteger a senha.", e
            );

        } finally {
            spec.clearPassword();
        }
    }
}
