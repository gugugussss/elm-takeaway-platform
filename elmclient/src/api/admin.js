import axios from 'axios';

export const adminApi = {
  login(adminName, password) {
    return axios.post('AdminController/login', null, {
      params: { adminName, password }
    });
  }
};

export const adminBusinessApi = {
  list(businessName, businessAddress) {
    return axios.get('AdminBusinessController/listBusiness', {
      params: { businessName, businessAddress }
    });
  },
  save(data) {
    return axios.post('AdminBusinessController/saveBusiness', null, {
      params: data
    });
  },
  update(data) {
    return axios.post('AdminBusinessController/updateBusiness', null, {
      params: data
    });
  },
  remove(businessId) {
    return axios.post('AdminBusinessController/removeBusiness', null, {
      params: { businessId }
    });
  },
  login(businessId, password) {
    return axios.post('AdminBusinessController/getBusinessByIdByPass', null, {
      params: { businessId, password }
    });
  }
};

export const adminFoodApi = {
  listByBusiness(businessId) {
    return axios.get('AdminFoodController/listFoodByBusinessId', {
      params: { businessId }
    });
  },
  getById(foodId) {
    return axios.get('AdminFoodController/getFoodById', {
      params: { foodId }
    });
  },
  save(data) {
    return axios.post('AdminFoodController/saveFood', null, {
      params: data
    });
  },
  update(data) {
    return axios.post('AdminFoodController/updateFood', null, {
      params: data
    });
  },
  remove(foodId) {
    return axios.post('AdminFoodController/removeFood', null, {
      params: { foodId }
    });
  }
};
