package com.scamshield.util;

import java.security.SecureRandom;
import java.security.MessageDigest;
import java.security.GeneralSecurityException;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class PasswordUtil {

	private static final int ITERATIONS = 600000;
	private static final int KEY_LENGTH = 256;
	private static final int SALT_LENGTH = 16;

	// Generate Password Hash
	public static String hashPassword(String password) throws GeneralSecurityException {

		byte[] salt = new byte[SALT_LENGTH];

		SecureRandom random = new SecureRandom();
		random.nextBytes(salt);

		PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, ITERATIONS, KEY_LENGTH);

		try {
			SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

			byte[] hash = factory.generateSecret(spec).getEncoded();

			return "PBKDF2$" + ITERATIONS + "$" + Base64.getEncoder().encodeToString(salt) + "$"
					+ Base64.getEncoder().encodeToString(hash);

		} finally {
			spec.clearPassword();
		}
	}

	// Verify Password
	public static boolean verifyPassword(String password, String storedHash) throws GeneralSecurityException {

		String[] parts = storedHash.split("\\$");

		if (parts.length != 4 || !parts[0].equals("PBKDF2")) {
			return false;
		}

		int iterations = Integer.parseInt(parts[1]);

		if (iterations < 1 || iterations > ITERATIONS) {
			return false;
		}

		byte[] salt = Base64.getDecoder().decode(parts[2]);
		byte[] expectedHash = Base64.getDecoder().decode(parts[3]);

		PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, iterations, expectedHash.length * 8);

		try {
			SecretKeyFactory factory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");

			byte[] actualHash = factory.generateSecret(spec).getEncoded();

			return MessageDigest.isEqual(expectedHash, actualHash);

		} finally {
			spec.clearPassword();
		}
	}
}