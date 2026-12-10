let salary_let = 50000;

if (true) {
    let salary_let = 80000;
    console.log("Inside block:", salary_let);
}

console.log("Outside block:", salary_let);

var salary = 50000;

if (true) {
    var salary = 80000;
    console.log("Inside block:", salary);
}

console.log("Outside block:", salary);
