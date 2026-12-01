#!/usr/bin/env node

/**
 * AKTU BCS552 Web Technology Lab - Experiment 07
 * Node.js Command-Line Utility
 * 
 * Features:
 * 1. Uppercase text conversion
 * 2. Factorial calculation
 * 3. Random secure password generation
 */

const crypto = require('crypto');

function printUsage() {
    console.log("==================================================");
    console.log("      AKTU BCS552 LAB: NODE.JS CLI UTILITY       ");
    console.log("==================================================");
    console.log("Usage: node utility.js <command> [arguments]\n");
    console.log("Commands:");
    console.log("  uppercase <string>      Convert input text to UPPERCASE");
    console.log("  factorial <number>      Compute factorial of non-negative integer");
    console.log("  password  [length]      Generate secure random password (default 12 chars)");
    console.log("==================================================");
}

const args = process.argv.slice(2);
const command = args[0] ? args[0].toLowerCase() : null;

if (!command) {
    printUsage();
    process.exit(0);
}

switch (command) {
    case 'uppercase': {
        const text = args.slice(1).join(' ');
        if (!text) {
            console.error("Error: Please provide text to convert to uppercase.");
            process.exit(1);
        }
        console.log("Input Text  : " + text);
        console.log("Output Text : " + text.toUpperCase());
        break;
    }

    case 'factorial': {
        const val = parseInt(args[1], 10);
        if (isNaN(val) || val < 0) {
            console.error("Error: Please provide a valid non-negative integer.");
            process.exit(1);
        }
        let fact = 1n;
        for (let i = 2n; i <= BigInt(val); i++) {
            fact *= i;
        }
        console.log(`Factorial of ${val} : ${fact.toString()}`);
        break;
    }

    case 'password': {
        const len = parseInt(args[1], 10) || 12;
        if (len < 6 || len > 64) {
            console.error("Error: Password length should be between 6 and 64.");
            process.exit(1);
        }
        const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()-_=+';
        let pwd = '';
        const randomBytes = crypto.randomBytes(len);
        for (let i = 0; i < len; i++) {
            pwd += chars[randomBytes[i] % chars.length];
        }
        console.log(`Generated Password (${len} characters) : ${pwd}`);
        break;
    }

    default:
        console.error(`Unknown command: '${command}'`);
        printUsage();
        process.exit(1);
}
