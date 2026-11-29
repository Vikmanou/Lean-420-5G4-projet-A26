// C helper functions for solving Project Euler

// Ported to C from C++ at:
// https://github.com/Vikmanou/Competitive-Programming/blob/main/project-euler/include/pe/math.hpp

#include <lean/lean.h>


static bool isPrime(uint64_t num) {
    if (num <= 1) return false;
    if (num <= 3) return true;
    if (num % 2 == 0 || num % 3 == 0) return false;

    for (uint64_t i = 5; i * i <= num; i += 6) {
        if (num % i == 0 || num % (i + 2) == 0) return false;
    }

    return true;
}

uint8_t pe_is_prime(b_lean_obj_arg n) {
    return isPrime(lean_uint64_of_nat(n));
}

static uint64_t reverseNum(uint64_t n) {
    uint64_t res = 0;

    while (n > 9) {
        short digit = n%10;
        res *= 10;
        res += digit;
        n /= 10;
    }

    return res*10 + n;
}

lean_obj_res pe_reverse_num(b_lean_obj_arg n) {
    return lean_uint64_to_nat(reverseNum(lean_uint64_of_nat(n)));
}

// getSieve and listPrimes
lean_obj_res pe_list_primes(b_lean_obj_arg n_) {
    uint64_t n = lean_uint64_of_nat(n_);
    lean_object* sieveObj = lean_alloc_sarray(1, n, n);
    uint8_t* sieve = lean_sarray_cptr(sieveObj);

    for (uint64_t i = 0; i < n; ++i) sieve[i] = true; // initialize

    // not prime
    if (n > 0) sieve[0] = false;
    if (n > 1) sieve[1] = false;

    for (uint64_t i = 2; i * i < n; ++i) {
        if (!sieve[i]) continue;

        for (uint64_t j = i * i; j < n; j += i) {
            sieve[j] = false; // can not be prime
        }
    }

    lean_object* primes = lean_array_push(lean_mk_empty_array(), lean_box(2));

    for (uint64_t p = 3; p < n; ++p) {
        if (sieve[p]) primes = lean_array_push(primes, lean_box(p));
    }

    lean_dec(sieveObj); // free sieve
    return primes;
}

lean_obj_res pe_get_smallest_prime_factors_sieve(b_lean_obj_arg n_) {
    uint64_t n = lean_uint64_of_nat(n_);
    lean_object* spfObj = lean_alloc_array(n + 1, n + 1);
    lean_object** spf = lean_array_cptr(spfObj);

    for (uint64_t i = 0; i <= n; ++i) {
        spf[i] = lean_box(i); // initialize
    }

    for (uint64_t i = 2; i * i <= n; ++i) {
        if (spf[i] != lean_box(i)) continue;

        for (uint64_t j = i * i; j <= n; j += i) {
            if (spf[j] == lean_box(j)) spf[j] = lean_box(i); // smallest factor
        }
    }

    return spfObj;
}

lean_obj_res pe_distinct_prime_factors(b_lean_obj_arg spf, b_lean_obj_arg n_) {
    uint64_t n = lean_uint64_of_nat(n_);
    lean_object* ret = lean_mk_empty_array();

    while (n > 1 && n < lean_array_size(spf)) { // stay in the sieve
        const uint64_t p = lean_uint64_of_nat(lean_array_get_core(spf, n));
        if (p < 2) break; // invalid sieve
        ret = lean_array_push(ret, lean_box(p));
        do { n /= p; } while (n % p == 0); // strip factor
    }

    return ret;
}