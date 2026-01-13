classdef NNVariationalAutoencoderMLP < NNVariationalAutoencoder
	%NNVariationalAutoencoderMLP is a neural-network variational autoencoder with a multilayer perceptron (MLP) encoder/decoder.
	% It is a subclass of <a href="matlab:help NNVariationalAutoencoder">NNVariationalAutoencoder</a>.
	%
	% A neural-network variational autoencoder with a multilayer perceptron backbone (NNVariationalAutoencoderMLP) comprises an encoder and a decoder and is trained in an unsupervised manner to maximise the evidence lower bound (ELBO).
	%  The encoder outputs the parameters of a Gaussian latent distribution (mean μ and log-variance log σ²); a latent sample z is obtained via the reparameterisation trick and decoded back to the input space.
	%  Training minimises the negative ELBO, i.e., a reconstruction term plus a Kullback–Leibler divergence that regularises the approximate posterior towards a standard normal prior N(0, I).
	%  This subclass uses a multilayer perceptron (MLP) as the encoder/decoder backbone and trains on a neural-network dataset (NNDataset).
	%
	% NNVariationalAutoencoderMLP methods (constructor):
	%  NNVariationalAutoencoderMLP - constructor
	%
	% NNVariationalAutoencoderMLP methods:
	%  set - sets values of a property
	%  check - checks the values of all properties
	%  getr - returns the raw value of a property
	%  get - returns the value of a property
	%  memorize - returns the value of a property and memorizes it
	%             (for RESULT, QUERY, and EVANESCENT properties)
	%  getPropSeed - returns the seed of a property
	%  isLocked - returns whether a property is locked
	%  lock - locks unreversibly a property
	%  isChecked - returns whether a property is checked
	%  checked - sets a property to checked
	%  unchecked - sets a property to NOT checked
	%
	% NNVariationalAutoencoderMLP methods (display):
	%  tostring - string with information about the a neural-network variational autoencoder with a multilayer perceptron backbone
	%  disp - displays information about the a neural-network variational autoencoder with a multilayer perceptron backbone
	%  tree - displays the tree of the a neural-network variational autoencoder with a multilayer perceptron backbone
	%
	% NNVariationalAutoencoderMLP methods (miscellanea):
	%  getNoValue - returns a pointer to a persistent instance of NoValue
	%               Use it as Element.getNoValue()
	%  getCallback - returns the callback to a property
	%  isequal - determines whether two a neural-network variational autoencoder with a multilayer perceptron backbone are equal (values, locked)
	%  getElementList - returns a list with all subelements
	%  copy - copies the a neural-network variational autoencoder with a multilayer perceptron backbone
	%
	% NNVariationalAutoencoderMLP methods (save/load, Static):
	%  save - saves BRAPH2 a neural-network variational autoencoder with a multilayer perceptron backbone as b2 file
	%  load - loads a BRAPH2 a neural-network variational autoencoder with a multilayer perceptron backbone from a b2 file
	%
	% NNVariationalAutoencoderMLP method (JSON encode):
	%  encodeJSON - returns a JSON string encoding the a neural-network variational autoencoder with a multilayer perceptron backbone
	%
	% NNVariationalAutoencoderMLP method (JSON decode, Static):
	%   decodeJSON - returns a JSON string encoding the a neural-network variational autoencoder with a multilayer perceptron backbone
	%
	% NNVariationalAutoencoderMLP methods (inspection, Static):
	%  getClass - returns the class of the a neural-network variational autoencoder with a multilayer perceptron backbone
	%  getSubclasses - returns all subclasses of NNVariationalAutoencoderMLP
	%  getProps - returns the property list of the a neural-network variational autoencoder with a multilayer perceptron backbone
	%  getPropNumber - returns the property number of the a neural-network variational autoencoder with a multilayer perceptron backbone
	%  existsProp - checks whether property exists/error
	%  existsTag - checks whether tag exists/error
	%  getPropProp - returns the property number of a property
	%  getPropTag - returns the tag of a property
	%  getPropCategory - returns the category of a property
	%  getPropFormat - returns the format of a property
	%  getPropDescription - returns the description of a property
	%  getPropSettings - returns the settings of a property
	%  getPropDefault - returns the default value of a property
	%  getPropDefaultConditioned - returns the conditioned default value of a property
	%  checkProp - checks whether a value has the correct format/error
	%
	% NNVariationalAutoencoderMLP methods (GUI):
	%  getPanelProp - returns a prop panel
	%
	% NNVariationalAutoencoderMLP methods (GUI, Static):
	%  getGUIMenuImport - returns the importer menu
	%  getGUIMenuExport - returns the exporter menu
	%
	% NNVariationalAutoencoderMLP methods (category, Static):
	%  getCategories - returns the list of categories
	%  getCategoryNumber - returns the number of categories
	%  existsCategory - returns whether a category exists/error
	%  getCategoryTag - returns the tag of a category
	%  getCategoryName - returns the name of a category
	%  getCategoryDescription - returns the description of a category
	%
	% NNVariationalAutoencoderMLP methods (format, Static):
	%  getFormats - returns the list of formats
	%  getFormatNumber - returns the number of formats
	%  existsFormat - returns whether a format exists/error
	%  getFormatTag - returns the tag of a format
	%  getFormatName - returns the name of a format
	%  getFormatDescription - returns the description of a format
	%  getFormatSettings - returns the settings for a format
	%  getFormatDefault - returns the default value for a format
	%  checkFormat - returns whether a value format is correct/error
	%
	% To print full list of constants, click here <a href="matlab:metaclass = ?NNVariationalAutoencoderMLP; properties = metaclass.PropertyList;for i = 1:1:length(properties), if properties(i).Constant, disp([properties(i).Name newline() tostring(properties(i).DefaultValue) newline()]), end, end">NNVariationalAutoencoderMLP constants</a>.
	%
	%
	% See also NNDataset, NNDatasetSplit, NNVariationalAutoencoder, NNAutoencoder.
	%
	% BUILD BRAPH2 BRAPH2.BUILD class_name 1
	
	properties (Constant) % properties
		NEURONS_PER_LAYER = NNVariationalAutoencoder.getPropNumber() + 1;
		NEURONS_PER_LAYER_TAG = 'NEURONS_PER_LAYER';
		NEURONS_PER_LAYER_CATEGORY = Category.PARAMETER;
		NEURONS_PER_LAYER_FORMAT = Format.RVECTOR;
	end
	methods % constructor
		function nnvae = NNVariationalAutoencoderMLP(varargin)
			%NNVariationalAutoencoderMLP() creates a a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% NNVariationalAutoencoderMLP(PROP, VALUE, ...) with property PROP initialized to VALUE.
			%
			% NNVariationalAutoencoderMLP(TAG, VALUE, ...) with property TAG set to VALUE.
			%
			% Multiple properties can be initialized at once identifying
			%  them with either property numbers (PROP) or tags (TAG).
			%
			%
			% See also Category, Format.
			
			nnvae = nnvae@NNVariationalAutoencoder(varargin{:});
		end
	end
	methods (Static) % inspection
		function build = getBuild()
			%GETBUILD returns the build of the a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% BUILD = NNVariationalAutoencoderMLP.GETBUILD() returns the build of 'NNVariationalAutoencoderMLP'.
			%
			% Alternative forms to call this method are:
			%  BUILD = NNVAE.GETBUILD() returns the build of the a neural-network variational autoencoder with a multilayer perceptron backbone NNVAE.
			%  BUILD = Element.GETBUILD(NNVAE) returns the build of 'NNVAE'.
			%  BUILD = Element.GETBUILD('NNVariationalAutoencoderMLP') returns the build of 'NNVariationalAutoencoderMLP'.
			%
			% Note that the Element.GETBUILD(NNVAE) and Element.GETBUILD('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			
			build = 1;
		end
		function nnvae_class = getClass()
			%GETCLASS returns the class of the a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% CLASS = NNVariationalAutoencoderMLP.GETCLASS() returns the class 'NNVariationalAutoencoderMLP'.
			%
			% Alternative forms to call this method are:
			%  CLASS = NNVAE.GETCLASS() returns the class of the a neural-network variational autoencoder with a multilayer perceptron backbone NNVAE.
			%  CLASS = Element.GETCLASS(NNVAE) returns the class of 'NNVAE'.
			%  CLASS = Element.GETCLASS('NNVariationalAutoencoderMLP') returns 'NNVariationalAutoencoderMLP'.
			%
			% Note that the Element.GETCLASS(NNVAE) and Element.GETCLASS('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			
			nnvae_class = 'NNVariationalAutoencoderMLP';
		end
		function subclass_list = getSubclasses()
			%GETSUBCLASSES returns all subclasses of the a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% LIST = NNVariationalAutoencoderMLP.GETSUBCLASSES() returns all subclasses of 'NNVariationalAutoencoderMLP'.
			%
			% Alternative forms to call this method are:
			%  LIST = NNVAE.GETSUBCLASSES() returns all subclasses of the a neural-network variational autoencoder with a multilayer perceptron backbone NNVAE.
			%  LIST = Element.GETSUBCLASSES(NNVAE) returns all subclasses of 'NNVAE'.
			%  LIST = Element.GETSUBCLASSES('NNVariationalAutoencoderMLP') returns all subclasses of 'NNVariationalAutoencoderMLP'.
			%
			% Note that the Element.GETSUBCLASSES(NNVAE) and Element.GETSUBCLASSES('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also subclasses.
			
			subclass_list = subclasses('NNVariationalAutoencoderMLP', [], [], true);
		end
		function prop_list = getProps(category)
			%GETPROPS returns the property list of a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% PROPS = NNVariationalAutoencoderMLP.GETPROPS() returns the property list of a neural-network variational autoencoder with a multilayer perceptron backbone
			%  as a row vector.
			%
			% PROPS = NNVariationalAutoencoderMLP.GETPROPS(CATEGORY) returns the property list 
			%  of category CATEGORY.
			%
			% Alternative forms to call this method are:
			%  PROPS = NNVAE.GETPROPS([CATEGORY]) returns the property list of the a neural-network variational autoencoder with a multilayer perceptron backbone NNVAE.
			%  PROPS = Element.GETPROPS(NNVAE[, CATEGORY]) returns the property list of 'NNVAE'.
			%  PROPS = Element.GETPROPS('NNVariationalAutoencoderMLP'[, CATEGORY]) returns the property list of 'NNVariationalAutoencoderMLP'.
			%
			% Note that the Element.GETPROPS(NNVAE) and Element.GETPROPS('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getPropNumber, Category.
			
			if nargin == 0
				prop_list = [ ...
					NNVariationalAutoencoder.getProps() ...
						NNVariationalAutoencoderMLP.NEURONS_PER_LAYER ...
						];
				return
			end
			
			switch category
				case Category.CONSTANT
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.CONSTANT) ...
						];
				case Category.METADATA
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.METADATA) ...
						];
				case Category.PARAMETER
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.PARAMETER) ...
						NNVariationalAutoencoderMLP.NEURONS_PER_LAYER ...
						];
				case Category.DATA
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.DATA) ...
						];
				case Category.RESULT
					prop_list = [
						NNVariationalAutoencoder.getProps(Category.RESULT) ...
						];
				case Category.QUERY
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.QUERY) ...
						];
				case Category.EVANESCENT
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.EVANESCENT) ...
						];
				case Category.FIGURE
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.FIGURE) ...
						];
				case Category.GUI
					prop_list = [ ...
						NNVariationalAutoencoder.getProps(Category.GUI) ...
						];
			end
		end
		function prop_number = getPropNumber(varargin)
			%GETPROPNUMBER returns the property number of a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% N = NNVariationalAutoencoderMLP.GETPROPNUMBER() returns the property number of a neural-network variational autoencoder with a multilayer perceptron backbone.
			%
			% N = NNVariationalAutoencoderMLP.GETPROPNUMBER(CATEGORY) returns the property number of a neural-network variational autoencoder with a multilayer perceptron backbone
			%  of category CATEGORY
			%
			% Alternative forms to call this method are:
			%  N = NNVAE.GETPROPNUMBER([CATEGORY]) returns the property number of the a neural-network variational autoencoder with a multilayer perceptron backbone NNVAE.
			%  N = Element.GETPROPNUMBER(NNVAE) returns the property number of 'NNVAE'.
			%  N = Element.GETPROPNUMBER('NNVariationalAutoencoderMLP') returns the property number of 'NNVariationalAutoencoderMLP'.
			%
			% Note that the Element.GETPROPNUMBER(NNVAE) and Element.GETPROPNUMBER('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getProps, Category.
			
			prop_number = numel(NNVariationalAutoencoderMLP.getProps(varargin{:}));
		end
		function check_out = existsProp(prop)
			%EXISTSPROP checks whether property exists in a neural-network variational autoencoder with a multilayer perceptron backbone/error.
			%
			% CHECK = NNVariationalAutoencoderMLP.EXISTSPROP(PROP) checks whether the property PROP exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = NNVAE.EXISTSPROP(PROP) checks whether PROP exists for NNVAE.
			%  CHECK = Element.EXISTSPROP(NNVAE, PROP) checks whether PROP exists for NNVAE.
			%  CHECK = Element.EXISTSPROP(NNVariationalAutoencoderMLP, PROP) checks whether PROP exists for NNVariationalAutoencoderMLP.
			%
			% Element.EXISTSPROP(PROP) throws an error if the PROP does NOT exist.
			%  Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%
			% Alternative forms to call this method are:
			%  NNVAE.EXISTSPROP(PROP) throws error if PROP does NOT exist for NNVAE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%  Element.EXISTSPROP(NNVAE, PROP) throws error if PROP does NOT exist for NNVAE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%  Element.EXISTSPROP(NNVariationalAutoencoderMLP, PROP) throws error if PROP does NOT exist for NNVariationalAutoencoderMLP.
			%   Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%
			% Note that the Element.EXISTSPROP(NNVAE) and Element.EXISTSPROP('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			check = any(prop == NNVariationalAutoencoderMLP.getProps());
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNVariationalAutoencoderMLP:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNVariationalAutoencoderMLP:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(prop, 100, ' ...') ' is not a valid prop for NNVariationalAutoencoderMLP.'] ...
					)
			end
		end
		function check_out = existsTag(tag)
			%EXISTSTAG checks whether tag exists in a neural-network variational autoencoder with a multilayer perceptron backbone/error.
			%
			% CHECK = NNVariationalAutoencoderMLP.EXISTSTAG(TAG) checks whether a property with tag TAG exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = NNVAE.EXISTSTAG(TAG) checks whether TAG exists for NNVAE.
			%  CHECK = Element.EXISTSTAG(NNVAE, TAG) checks whether TAG exists for NNVAE.
			%  CHECK = Element.EXISTSTAG(NNVariationalAutoencoderMLP, TAG) checks whether TAG exists for NNVariationalAutoencoderMLP.
			%
			% Element.EXISTSTAG(TAG) throws an error if the TAG does NOT exist.
			%  Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%
			% Alternative forms to call this method are:
			%  NNVAE.EXISTSTAG(TAG) throws error if TAG does NOT exist for NNVAE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%  Element.EXISTSTAG(NNVAE, TAG) throws error if TAG does NOT exist for NNVAE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%  Element.EXISTSTAG(NNVariationalAutoencoderMLP, TAG) throws error if TAG does NOT exist for NNVariationalAutoencoderMLP.
			%   Error id: [BRAPH2:NNVariationalAutoencoderMLP:WrongInput]
			%
			% Note that the Element.EXISTSTAG(NNVAE) and Element.EXISTSTAG('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			nnvariationalautoencodermlp_tag_list = cellfun(@(x) NNVariationalAutoencoderMLP.getPropTag(x), num2cell(NNVariationalAutoencoderMLP.getProps()), 'UniformOutput', false);
			check = any(strcmp(tag, nnvariationalautoencodermlp_tag_list));
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNVariationalAutoencoderMLP:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNVariationalAutoencoderMLP:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tag ' is not a valid tag for NNVariationalAutoencoderMLP.'] ...
					)
			end
		end
		function prop = getPropProp(pointer)
			%GETPROPPROP returns the property number of a property.
			%
			% PROP = Element.GETPROPPROP(PROP) returns PROP, i.e., the 
			%  property number of the property PROP.
			%
			% PROP = Element.GETPROPPROP(TAG) returns the property number 
			%  of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  PROPERTY = NNVAE.GETPROPPROP(POINTER) returns property number of POINTER of NNVAE.
			%  PROPERTY = Element.GETPROPPROP(NNVariationalAutoencoderMLP, POINTER) returns property number of POINTER of NNVariationalAutoencoderMLP.
			%  PROPERTY = NNVAE.GETPROPPROP(NNVariationalAutoencoderMLP, POINTER) returns property number of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPPROP(NNVAE) and Element.GETPROPPROP('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getPropFormat, getPropTag, getPropCategory, getPropDescription,
			%  getPropSettings, getPropDefault, checkProp.
			
			if ischar(pointer)
				nnvariationalautoencodermlp_tag_list = cellfun(@(x) NNVariationalAutoencoderMLP.getPropTag(x), num2cell(NNVariationalAutoencoderMLP.getProps()), 'UniformOutput', false);
				prop = find(strcmp(pointer, nnvariationalautoencodermlp_tag_list)); % tag = pointer
			else % numeric
				prop = pointer;
			end
		end
		function tag = getPropTag(pointer)
			%GETPROPTAG returns the tag of a property.
			%
			% TAG = Element.GETPROPTAG(PROP) returns the tag TAG of the 
			%  property PROP.
			%
			% TAG = Element.GETPROPTAG(TAG) returns TAG, i.e. the tag of 
			%  the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  TAG = NNVAE.GETPROPTAG(POINTER) returns tag of POINTER of NNVAE.
			%  TAG = Element.GETPROPTAG(NNVariationalAutoencoderMLP, POINTER) returns tag of POINTER of NNVariationalAutoencoderMLP.
			%  TAG = NNVAE.GETPROPTAG(NNVariationalAutoencoderMLP, POINTER) returns tag of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPTAG(NNVAE) and Element.GETPROPTAG('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropSettings, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			if ischar(pointer)
				tag = pointer;
			else % numeric
				prop = pointer;
				
				switch prop
					case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER
						tag = NNVariationalAutoencoderMLP.NEURONS_PER_LAYER_TAG;
					otherwise
						tag = getPropTag@NNVariationalAutoencoder(prop);
				end
			end
		end
		function prop_category = getPropCategory(pointer)
			%GETPROPCATEGORY returns the category of a property.
			%
			% CATEGORY = Element.GETPROPCATEGORY(PROP) returns the category of the
			%  property PROP.
			%
			% CATEGORY = Element.GETPROPCATEGORY(TAG) returns the category of the
			%  property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  CATEGORY = NNVAE.GETPROPCATEGORY(POINTER) returns category of POINTER of NNVAE.
			%  CATEGORY = Element.GETPROPCATEGORY(NNVariationalAutoencoderMLP, POINTER) returns category of POINTER of NNVariationalAutoencoderMLP.
			%  CATEGORY = NNVAE.GETPROPCATEGORY(NNVariationalAutoencoderMLP, POINTER) returns category of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPCATEGORY(NNVAE) and Element.GETPROPCATEGORY('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also Category, getPropProp, getPropTag, getPropSettings,
			%  getPropFormat, getPropDescription, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER
					prop_category = NNVariationalAutoencoderMLP.NEURONS_PER_LAYER_CATEGORY;
				otherwise
					prop_category = getPropCategory@NNVariationalAutoencoder(prop);
			end
		end
		function prop_format = getPropFormat(pointer)
			%GETPROPFORMAT returns the format of a property.
			%
			% FORMAT = Element.GETPROPFORMAT(PROP) returns the
			%  format of the property PROP.
			%
			% FORMAT = Element.GETPROPFORMAT(TAG) returns the
			%  format of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  FORMAT = NNVAE.GETPROPFORMAT(POINTER) returns format of POINTER of NNVAE.
			%  FORMAT = Element.GETPROPFORMAT(NNVariationalAutoencoderMLP, POINTER) returns format of POINTER of NNVariationalAutoencoderMLP.
			%  FORMAT = NNVAE.GETPROPFORMAT(NNVariationalAutoencoderMLP, POINTER) returns format of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPFORMAT(NNVAE) and Element.GETPROPFORMAT('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropCategory,
			%  getPropDescription, getPropSettings, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER
					prop_format = NNVariationalAutoencoderMLP.NEURONS_PER_LAYER_FORMAT;
				otherwise
					prop_format = getPropFormat@NNVariationalAutoencoder(prop);
			end
		end
		function prop_description = getPropDescription(pointer)
			%GETPROPDESCRIPTION returns the description of a property.
			%
			% DESCRIPTION = Element.GETPROPDESCRIPTION(PROP) returns the
			%  description of the property PROP.
			%
			% DESCRIPTION = Element.GETPROPDESCRIPTION(TAG) returns the
			%  description of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DESCRIPTION = NNVAE.GETPROPDESCRIPTION(POINTER) returns description of POINTER of NNVAE.
			%  DESCRIPTION = Element.GETPROPDESCRIPTION(NNVariationalAutoencoderMLP, POINTER) returns description of POINTER of NNVariationalAutoencoderMLP.
			%  DESCRIPTION = NNVAE.GETPROPDESCRIPTION(NNVariationalAutoencoderMLP, POINTER) returns description of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPDESCRIPTION(NNVAE) and Element.GETPROPDESCRIPTION('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory,
			%  getPropFormat, getPropSettings, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER
					prop_description = 'NEURONS_PER_LAYER (parameter, rvector) are the hidden-layer widths for the MLP encoder/decoder (mirrored in the decoder).';
				case NNVariationalAutoencoderMLP.ELCLASS
					prop_description = 'ELCLASS (constant, string) is the class of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.NAME
					prop_description = 'NAME (constant, string) is the name of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.DESCRIPTION
					prop_description = 'DESCRIPTION (constant, string) is the description of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.TEMPLATE
					prop_description = 'TEMPLATE (parameter, item) is the template of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.ID
					prop_description = 'ID (data, string) is a few-letter code of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.LABEL
					prop_description = 'LABEL (metadata, string) is an extended label of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.NOTES
					prop_description = 'NOTES (metadata, string) are some specific notes of the neural-network variational autoencoder (MLP).';
				case NNVariationalAutoencoderMLP.D
					prop_description = 'D (data, item) is the dataset used to train the variational autoencoder. Its data-point class DP_CLASS must belong to the compatible set DP_CLASSES.';
				case NNVariationalAutoencoderMLP.DP_CLASSES
					prop_description = 'DP_CLASSES (parameter, classlist) is the list of compatible data-point classes for this variational autoencoder.';
				case NNVariationalAutoencoderMLP.INPUTS
					prop_description = 'INPUTS (query, cell) constructs and returns the input matrix from dataset D by flattening each input to length SIZE_INPUT and stacking column-wise.';
				case NNVariationalAutoencoderMLP.TARGETS
					prop_description = 'TARGETS (query, stringlist) constructs and returns the targets from dataset D (if applicable).';
				case NNVariationalAutoencoderMLP.SIZE_INPUT
					prop_description = 'SIZE_INPUT (parameter, rvector) is the size of the input data once flattened (scalar number of features).';
				case NNVariationalAutoencoderMLP.ITERATION_DIM
					prop_description = 'ITERATION_DIM (parameter, scalar) is used by minibatchqueue (MBQ) to indicate the concatenation/batch dimension.';
				case NNVariationalAutoencoderMLP.MINIBATCH_FORMAT_INPUT
					prop_description = 'MINIBATCH_FORMAT_INPUT (query, string) is a dlarray label string for input mini-batches (e.g., "CB"), used by minibatchqueue (MBQ).';
				case NNVariationalAutoencoderMLP.MINIBATCH_FORMAT_TARGET
					prop_description = 'MINIBATCH_FORMAT_TARGET (query, string) is a dlarray label string for target mini-batches (may be empty), used by minibatchqueue (MBQ).';
				case NNVariationalAutoencoderMLP.TRAIN
					prop_description = 'TRAIN (query, empty) configures an MLP encoder/decoder and then trains via the superclass to minimise LOSS_FN (negative ELBO) using a mini-batch loop.';
				otherwise
					prop_description = getPropDescription@NNVariationalAutoencoder(prop);
			end
		end
		function prop_settings = getPropSettings(pointer)
			%GETPROPSETTINGS returns the settings of a property.
			%
			% SETTINGS = Element.GETPROPSETTINGS(PROP) returns the
			%  settings of the property PROP.
			%
			% SETTINGS = Element.GETPROPSETTINGS(TAG) returns the
			%  settings of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  SETTINGS = NNVAE.GETPROPSETTINGS(POINTER) returns settings of POINTER of NNVAE.
			%  SETTINGS = Element.GETPROPSETTINGS(NNVariationalAutoencoderMLP, POINTER) returns settings of POINTER of NNVariationalAutoencoderMLP.
			%  SETTINGS = NNVAE.GETPROPSETTINGS(NNVariationalAutoencoderMLP, POINTER) returns settings of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPSETTINGS(NNVAE) and Element.GETPROPSETTINGS('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER
					prop_settings = Format.getFormatSettings(Format.RVECTOR);
				case NNVariationalAutoencoderMLP.TEMPLATE
					prop_settings = 'NNVariationalAutoencoderMLP';
				case NNVariationalAutoencoderMLP.D
					prop_settings = 'NNDataset';
				otherwise
					prop_settings = getPropSettings@NNVariationalAutoencoder(prop);
			end
		end
		function prop_default = getPropDefault(pointer)
			%GETPROPDEFAULT returns the default value of a property.
			%
			% DEFAULT = NNVariationalAutoencoderMLP.GETPROPDEFAULT(PROP) returns the default 
			%  value of the property PROP.
			%
			% DEFAULT = NNVariationalAutoencoderMLP.GETPROPDEFAULT(TAG) returns the default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = NNVAE.GETPROPDEFAULT(POINTER) returns the default value of POINTER of NNVAE.
			%  DEFAULT = Element.GETPROPDEFAULT(NNVariationalAutoencoderMLP, POINTER) returns the default value of POINTER of NNVariationalAutoencoderMLP.
			%  DEFAULT = NNVAE.GETPROPDEFAULT(NNVariationalAutoencoderMLP, POINTER) returns the default value of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPDEFAULT(NNVAE) and Element.GETPROPDEFAULT('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also getPropDefaultConditioned, getPropProp, getPropTag, getPropSettings, 
			%  getPropCategory, getPropFormat, getPropDescription, checkProp.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER
					prop_default = [64 64];
				case NNVariationalAutoencoderMLP.ELCLASS
					prop_default = 'NNVariationalAutoencoderMLP';
				case NNVariationalAutoencoderMLP.NAME
					prop_default = 'Neural Network Variational Autoencoder (MLP)';
				case NNVariationalAutoencoderMLP.DESCRIPTION
					prop_default = 'A neural-network variational autoencoder with a multilayer perceptron backbone (NNVariationalAutoencoderMLP) comprises an encoder and a decoder and is trained in an unsupervised manner to maximise the evidence lower bound (ELBO). The encoder outputs the parameters of a Gaussian latent distribution (mean μ and log-variance log σ²); a latent sample z is obtained via the reparameterisation trick and decoded back to the input space. Training minimises the negative ELBO, i.e., a reconstruction term plus a Kullback–Leibler divergence that regularises the approximate posterior towards a standard normal prior N(0, I). This subclass uses a multilayer perceptron (MLP) as the encoder/decoder backbone and trains on a neural-network dataset (NNDataset).';
				case NNVariationalAutoencoderMLP.TEMPLATE
					prop_default = Format.getFormatDefault(Format.ITEM, NNVariationalAutoencoderMLP.getPropSettings(prop));
				case NNVariationalAutoencoderMLP.ID
					prop_default = 'NNVariationalAutoencoderMLP ID';
				case NNVariationalAutoencoderMLP.LABEL
					prop_default = 'NNVariationalAutoencoderMLP label';
				case NNVariationalAutoencoderMLP.NOTES
					prop_default = 'NNVariationalAutoencoderMLP notes';
				case NNVariationalAutoencoderMLP.D
					prop_default = NNDataset('DP_CLASS', 'NNDataPoint');
				case NNVariationalAutoencoderMLP.DP_CLASSES
					prop_default = {'NNDataPoint' 'NNDataPoint_RamanSpectra' 'NNDataPoint_Image'};
				case NNVariationalAutoencoderMLP.SIZE_INPUT
					prop_default = 784;
				case NNVariationalAutoencoderMLP.ITERATION_DIM
					prop_default = 2;
				case NNVariationalAutoencoderMLP.MINIBATCH_FORMAT_INPUT
					prop_default = 'CB';
				case NNVariationalAutoencoderMLP.MINIBATCH_FORMAT_TARGET
					prop_default = '';
				otherwise
					prop_default = getPropDefault@NNVariationalAutoencoder(prop);
			end
		end
		function prop_default = getPropDefaultConditioned(pointer)
			%GETPROPDEFAULTCONDITIONED returns the conditioned default value of a property.
			%
			% DEFAULT = NNVariationalAutoencoderMLP.GETPROPDEFAULTCONDITIONED(PROP) returns the conditioned default 
			%  value of the property PROP.
			%
			% DEFAULT = NNVariationalAutoencoderMLP.GETPROPDEFAULTCONDITIONED(TAG) returns the conditioned default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = NNVAE.GETPROPDEFAULTCONDITIONED(POINTER) returns the conditioned default value of POINTER of NNVAE.
			%  DEFAULT = Element.GETPROPDEFAULTCONDITIONED(NNVariationalAutoencoderMLP, POINTER) returns the conditioned default value of POINTER of NNVariationalAutoencoderMLP.
			%  DEFAULT = NNVAE.GETPROPDEFAULTCONDITIONED(NNVariationalAutoencoderMLP, POINTER) returns the conditioned default value of POINTER of NNVariationalAutoencoderMLP.
			%
			% Note that the Element.GETPROPDEFAULTCONDITIONED(NNVAE) and Element.GETPROPDEFAULTCONDITIONED('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also conditioning, getPropDefault, getPropProp, getPropTag, 
			%  getPropSettings, getPropCategory, getPropFormat, getPropDescription, 
			%  checkProp.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			prop_default = NNVariationalAutoencoderMLP.conditioning(prop, NNVariationalAutoencoderMLP.getPropDefault(prop));
		end
	end
	methods (Static) % checkProp
		function prop_check = checkProp(pointer, value)
			%CHECKPROP checks whether a value has the correct format/error.
			%
			% CHECK = NNVAE.CHECKPROP(POINTER, VALUE) checks whether
			%  VALUE is an acceptable value for the format of the property
			%  POINTER (POINTER = PROP or TAG).
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  CHECK = NNVAE.CHECKPROP(POINTER, VALUE) checks VALUE format for PROP of NNVAE.
			%  CHECK = Element.CHECKPROP(NNVariationalAutoencoderMLP, PROP, VALUE) checks VALUE format for PROP of NNVariationalAutoencoderMLP.
			%  CHECK = NNVAE.CHECKPROP(NNVariationalAutoencoderMLP, PROP, VALUE) checks VALUE format for PROP of NNVariationalAutoencoderMLP.
			% 
			% NNVAE.CHECKPROP(POINTER, VALUE) throws an error if VALUE is
			%  NOT an acceptable value for the format of the property POINTER.
			%  Error id: €BRAPH2.STR€:NNVariationalAutoencoderMLP:€BRAPH2.WRONG_INPUT€
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  NNVAE.CHECKPROP(POINTER, VALUE) throws error if VALUE has not a valid format for PROP of NNVAE.
			%   Error id: €BRAPH2.STR€:NNVariationalAutoencoderMLP:€BRAPH2.WRONG_INPUT€
			%  Element.CHECKPROP(NNVariationalAutoencoderMLP, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNVariationalAutoencoderMLP.
			%   Error id: €BRAPH2.STR€:NNVariationalAutoencoderMLP:€BRAPH2.WRONG_INPUT€
			%  NNVAE.CHECKPROP(NNVariationalAutoencoderMLP, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNVariationalAutoencoderMLP.
			%   Error id: €BRAPH2.STR€:NNVariationalAutoencoderMLP:€BRAPH2.WRONG_INPUT€]
			% 
			% Note that the Element.CHECKPROP(NNVAE) and Element.CHECKPROP('NNVariationalAutoencoderMLP')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropSettings,
			% getPropCategory, getPropFormat, getPropDescription, getPropDefault.
			
			prop = NNVariationalAutoencoderMLP.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderMLP.NEURONS_PER_LAYER % __NNVariationalAutoencoderMLP.NEURONS_PER_LAYER__
					check = Format.checkFormat(Format.RVECTOR, value, NNVariationalAutoencoderMLP.getPropSettings(prop));
				case NNVariationalAutoencoderMLP.TEMPLATE % __NNVariationalAutoencoderMLP.TEMPLATE__
					check = Format.checkFormat(Format.ITEM, value, NNVariationalAutoencoderMLP.getPropSettings(prop));
				case NNVariationalAutoencoderMLP.D % __NNVariationalAutoencoderMLP.D__
					check = Format.checkFormat(Format.ITEM, value, NNVariationalAutoencoderMLP.getPropSettings(prop));
				otherwise
					if prop <= NNVariationalAutoencoder.getPropNumber()
						check = checkProp@NNVariationalAutoencoder(prop, value);
					end
			end
			
			if nargout == 1
				prop_check = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNVariationalAutoencoderMLP:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNVariationalAutoencoderMLP:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(value, 100, ' ...') ' is not a valid property ' NNVariationalAutoencoderMLP.getPropTag(prop) ' (' NNVariationalAutoencoderMLP.getFormatTag(NNVariationalAutoencoderMLP.getPropFormat(prop)) ').'] ...
					)
			end
		end
	end
	methods (Access=protected) % postset
		function postset(nnvae, prop)
			%POSTSET postprocessing after a prop has been set.
			%
			% POSTPROCESSING(EL, PROP) postprocessesing after PROP has been set. By
			%  default, this function does not do anything, so it should be implemented
			%  in the subclasses of Element when needed.
			%
			% This postprocessing occurs only when PROP is set.
			%
			% See also conditioning, preset, checkProp, postprocessing, calculateValue,
			%  checkValue.
			
			switch prop
				case NNVariationalAutoencoderMLP.D % __NNVariationalAutoencoderMLP.D__
					if ~isequal(nnvae.get('D').get('DP_DICT').get('LENGTH'), 0)
					    input_data = cell2mat(nnvae.get('D').get('DP_DICT').get('IT', 1).get('INPUT'));
					    size_input = size(input_data);
					    nnvae.set('SIZE_INPUT', prod(size_input));
					end
					
				otherwise
					if prop <= NNVariationalAutoencoder.getPropNumber()
						postset@NNVariationalAutoencoder(nnvae, prop);
					end
			end
		end
	end
	methods (Access=protected) % calculate value
		function value = calculateValue(nnvae, prop, varargin)
			%CALCULATEVALUE calculates the value of a property.
			%
			% VALUE = CALCULATEVALUE(EL, PROP) calculates the value of the property
			%  PROP. It works only with properties with Category.RESULT,
			%  Category.QUERY, and Category.EVANESCENT. By default this function
			%  returns the default value for the prop and should be implemented in the
			%  subclasses of Element when needed.
			%
			% VALUE = CALCULATEVALUE(EL, PROP, VARARGIN) works with properties with
			%  Category.QUERY.
			%
			% See also getPropDefaultConditioned, conditioning, preset, checkProp,
			%  postset, postprocessing, checkValue.
			
			switch prop
				case NNVariationalAutoencoderMLP.INPUTS % __NNVariationalAutoencoderMLP.INPUTS__
					% inputs = nn.get('INPUTS', D) returns a cell/matrix of inputs for all data points in dataset D.
					if isempty(varargin)
					    value = {};
					    return
					end
					d = varargin{1};
					inputs_group = d.get('INPUTS');
					if isempty(inputs_group)
					    value = {};
					else
					    s1 = nnvae.get('SIZE_INPUT');
					    flat_cells = cellfun(@(c) c{1}, inputs_group, 'UniformOutput', false);
					    value = reshape(cat(1, flat_cells{:}), s1, []);
					end
					
				case NNVariationalAutoencoderMLP.TARGETS % __NNVariationalAutoencoderMLP.TARGETS__
					% targets = nn.get('TARGETS', D) returns targets for all data points in dataset D (if used).
					if isempty(varargin)
					    value = {};
					    return
					end
					d = varargin{1};
					targets_group = d.get('TARGETS');
					if isempty(targets_group)
					    value = {};
					else
					    flat_cells = cellfun(@(c) c{1}, targets_group, 'UniformOutput', false);
					    value = cat(1, flat_cells{:});
					end
					
				case NNVariationalAutoencoderMLP.TRAIN % __NNVariationalAutoencoderMLP.TRAIN__
					% --- Set up ENCODER ---
					% Retrieve hyperparameters
					neurons = nnvae.get('NEURONS_PER_LAYER');
					numLatentChannels = nnvae.get('NUM_LATENT_REP');
					inputSize = nnvae.get('SIZE_INPUT');
					numFeature = prod(inputSize);
					
					if nnvae.isLocked('ENCODER')
					    value = {};
					    return
					end
					
					% Define layers
					layersE = [
					    featureInputLayer(numFeature, Normalization="none")
					    ];
					for i = 1:length(neurons)
					    n = neurons(i);
					    layersE = [
					        layersE
					        fullyConnectedLayer(n)
					        reluLayer
					        ];
					end
					layersE = [
					    layersE
					    fullyConnectedLayer(2*numLatentChannels, Name="latentOutput")
					    samplingLayer
					    ];
					nnvae.set('ENCODER', dlnetwork(layersE));
					
					% --- Set up DECODER ---
					% Define layers
					layersD = [
					    featureInputLayer(numLatentChannels, Normalization="none")
					    ];
					for i = length(neurons):-1:1
					    n = neurons(i);
					    layersD = [
					        layersD
					        fullyConnectedLayer(n)
					        reluLayer
					        ];
					end
					layersD = [
					    layersD
					    fullyConnectedLayer(numFeature)
					    leakyReluLayer(1)
					    ];
					nnvae.set('DECODER', dlnetwork(layersD));
					
					value = calculateValue@NNVariationalAutoencoder(nnvae, prop);
					
				otherwise
					if prop <= NNVariationalAutoencoder.getPropNumber()
						value = calculateValue@NNVariationalAutoencoder(nnvae, prop, varargin{:});
					else
						value = calculateValue@Element(nnvae, prop, varargin{:});
					end
			end
			
		end
	end
	methods (Access=protected) % check value
		function [check, msg] = checkValue(nnvae, prop, value)
			%CHECKVALUE checks the value of a property after it is set/calculated.
			%
			% [CHECK, MSG] = CHECKVALUE(EL, PROP, VALUE) checks the value
			%  of the property PROP after it is set/calculated. This function by
			%  default returns a CHECK = true and MSG = '. It should be implemented in
			%  the subclasses of Element when needed.
			%
			% See also conditioning, preset, checkProp, postset, postprocessing,
			%  calculateValue.
			
			check = true;
			msg = ['Error while checking ' tostring(nnvae) ' ' nnvae.getPropTag(prop) '.'];
			
			switch prop
				case NNVariationalAutoencoderMLP.D % __NNVariationalAutoencoderMLP.D__
					check = ismember(value.get('DP_CLASS'), nnvae.get('DP_CLASSES'));
					
				otherwise
					if prop <= NNVariationalAutoencoder.getPropNumber()
						[check, msg] = checkValue@NNVariationalAutoencoder(nnvae, prop, value);
					end
			end
		end
	end
end
