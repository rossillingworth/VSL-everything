import {Decimal} from 'decimal.js';
import {earthMassInKg, earthRadiusInMeters, gravitationalConstantG, lightSpeedInMetersPerSecond} from './constant';

// based on
// https://www.engineersedge.com/calculators/gravitational_time_dilation_15003.htm
// timeDilation = sqrt(1 - 2U)
// U = GM / r * c^2
// multiplier = (1-2GM/Rm*C^2) / (1-2GM/Ro*C^2)

// E= MC^2

const one = new Decimal('1');
const two = new Decimal('2');

const C = new Decimal(lightSpeedInMetersPerSecond);
const C_Squared = C.times(C);
const G = new Decimal(gravitationalConstantG);

const massEarth = new Decimal(earthMassInKg);
const Rm = new Decimal(earthRadiusInMeters);
const Ro = Rm.plus(one);
const t = new Decimal('1');

console.log("############################");
console.log("## Constants       #########");
console.log("############################");
console.log("C",C);
console.log("C Squared",C_Squared);
console.log("Mass: Earth",massEarth);

console.log("############################");
console.log("## Base Calculations  ######");
console.log("############################");
const uSurface = calcU(G,massEarth,Rm,C);
const u1Meter  = calcU(G,massEarth,Ro,C);
const dilationSurface = calcDilation(uSurface);
const dilation1Meter = calcDilation(u1Meter);

console.log("Um",uSurface);
console.log("Uo",u1Meter);
console.log("dT surface:",dilationSurface);
console.log("dT 1Meter::",dilation1Meter);

console.log("############################");
console.log("## Output 1        #########");
console.log("############################");
// calculate the energy difference 1-meter of time dilation makes, hence inverted
const inv = one.minus(dilationSurface.dividedBy(dilation1Meter))
console.log("Inverted",inv)
console.log("??",C_Squared.times(inv))

console.log("############################");
console.log("## Output 2        #########");
console.log("############################");
// or just multiple C^2 by dilation to find...
const energy1Meter = C_Squared.times(dilation1Meter);
const energySurface = C_Squared.times(dilationSurface)
console.log("E:",energy1Meter);
console.log("E:",energySurface);
console.log("E:",energy1Meter.minus(energySurface));


// recalc by square, fails, as time dilation already takes sperical surface into account?
// const c1Meter = C.times(dilation1Meter);
// const C_SQ_1Meter = c1Meter.times(c1Meter);
// const cSurface = C.times(dilationSurface);
// const C_SQ_Surface = cSurface.times(cSurface);
// console.log("E2:",C_SQ_1Meter);
// console.log("E2:",C_SQ_Surface);
// console.log("E2:",C_SQ_1Meter.minus(C_SQ_Surface));


// console.log("test",(one.minus(two.times(new Decimal('9.99999999303923470251e-1')))).dividedBy(one.minus(two.times(new Decimal('9.99999999833093511370e-1')))));

function calcU(G:Decimal,M:Decimal,R:Decimal,C:Decimal):Decimal{
  const GM = G.times(M);
  const RC2 = R.times(C).times(C);
  const U = GM.dividedBy(RC2)
  return U;
}

function calcDilation(U:Decimal){
  return (one.minus(two.times(U))).squareRoot();
}
