#!/usr/bin/env python3
"""
Generate a secure JWT secret key for EventSphere
"""

import secrets

def generate_jwt_secret():
    """Generate a secure random JWT secret"""
    secret = secrets.token_urlsafe(32)
    return secret

def main():
    print("=" * 60)
    print("  EventSphere - JWT Secret Generator")
    print("=" * 60)
    print()
    
    secret = generate_jwt_secret()
    
    print("Your secure JWT secret key:")
    print()
    print(f"  {secret}")
    print()
    print("=" * 60)
    print()
    print("Next steps:")
    print("1. Copy the key above")
    print("2. Open backend/.env in a text editor")
    print("3. Find the line: JWT_SECRET=your-secret-key")
    print("4. Replace with: JWT_SECRET=" + secret)
    print("5. Save the file")
    print()
    print("=" * 60)
    print()
    
    # Try to update .env file automatically
    try:
        env_path = "backend/.env"
        with open(env_path, 'r') as f:
            content = f.read()
        
        # Replace JWT_SECRET line
        lines = content.split('\n')
        updated = False
        for i, line in enumerate(lines):
            if line.startswith('JWT_SECRET='):
                lines[i] = f'JWT_SECRET={secret}'
                updated = True
                break
        
        if updated:
            with open(env_path, 'w') as f:
                f.write('\n'.join(lines))
            print("✅ SUCCESS! JWT_SECRET has been automatically updated in backend/.env")
            print()
        else:
            print("⚠️  Please manually update JWT_SECRET in backend/.env")
            print()
    except FileNotFoundError:
        print("⚠️  backend/.env not found. Please create it from backend/.env.example")
        print()
    except Exception as e:
        print(f"⚠️  Could not auto-update .env: {e}")
        print("   Please manually update JWT_SECRET in backend/.env")
        print()
    
    input("Press Enter to exit...")

if __name__ == "__main__":
    main()
