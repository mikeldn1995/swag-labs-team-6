// Public demonstration accounts advertised on the Swag Labs login page.
// These are not personal credentials.
export const accounts = {
  standard: { username: 'standard_user', password: 'secret_sauce' },
  locked: { username: 'locked_out_user', password: 'secret_sauce' },
};

export const invalidCredentials = [
  { label: 'wrong password', username: 'standard_user', password: 'wrong_password' },
  { label: 'unknown username', username: 'invalid_user', password: 'secret_sauce' },
];

export const missingCredentials = [
  { label: 'both fields empty', username: '', password: '', error: 'Epic sadface: Username is required' },
  { label: 'username empty', username: '', password: 'secret_sauce', error: 'Epic sadface: Username is required' },
  { label: 'password empty', username: 'standard_user', password: '', error: 'Epic sadface: Password is required' },
];

export const errors = {
  credentials: 'Epic sadface: Username and password do not match any user in this service',
  locked: 'Epic sadface: Sorry, this user has been locked out.',
};

export const checkoutCustomer = { firstName: 'Test', lastName: 'Tester', postalCode: '02600' };

// Recorded test-plan observation for this two-product demo basket, not a tax specification.
export const checkoutBaseline = { taxCents: 320 };

export type Product = { id: number; name: string; price: string; description: string };

// Prices come from the approved plan; descriptions were checked on the public demo.
export const products = {
  backpack: {
    id: 4,
    name: 'Sauce Labs Backpack',
    price: '$29.99',
    description: 'carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection.',
  },
  bikeLight: {
    id: 0,
    name: 'Sauce Labs Bike Light',
    price: '$9.99',
    description: "A red light isn't the desired state in testing but it sure helps when riding your bike at night. Water-resistant with 3 lighting modes, 1 AAA battery included.",
  },
} satisfies Record<string, Product>;

export const sortOptions = [
  { value: 'az', label: 'Name (A to Z)', field: 'name', descending: false },
  { value: 'za', label: 'Name (Z to A)', field: 'name', descending: true },
  { value: 'lohi', label: 'Price (low to high)', field: 'price', descending: false },
  { value: 'hilo', label: 'Price (high to low)', field: 'price', descending: true },
] as const;
