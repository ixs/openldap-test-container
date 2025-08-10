# openldap test containers

I was developing some openldap related tooling and found that there's a distinct lack of documentation about openldap backends.

Specifically `back-perl` and `back-sock` are barely documented. `back-sql` has documentation but is actually very limited and not usable for my usecase
I found.

Using the `back-perl` backend, care must be taken that the runnig slapd does not mess with the perl data structures. During my testing I found that
the `@res` hash got turned from an ldif string into a null-byte separated string on subsequent accesses. 
The current perl code in `SampleLDAP.pm` prevents this.
