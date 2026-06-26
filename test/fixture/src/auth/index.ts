import { hash, compare } from "bcrypt";

export interface AuthConfig {
  jwtSecret: string;
  tokenExpiry: number;
  saltRounds: number;
}

export async function hashPassword(password: string, rounds: number = 10): Promise<string> {
  return hash(password, rounds);
}

export async function verifyPassword(password: string, hashed: string): Promise<boolean> {
  return compare(password, hashed);
}

export function generateToken(userId: string, config: AuthConfig): string {
  // Simplified for test fixture
  return Buffer.from(JSON.stringify({ userId, exp: Date.now() + config.tokenExpiry })).toString("base64");
}
