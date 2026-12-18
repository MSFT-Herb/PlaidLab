const policy: Readonly<{ lattice: boolean }> = require('../policy.json');

export function assertLatticeAvailable(): void {
    if (policy.lattice !== true) {
        throw new Error('Lattice - Currently disabled. Local memory, journal and saved evidence remain available.');
    }
}
