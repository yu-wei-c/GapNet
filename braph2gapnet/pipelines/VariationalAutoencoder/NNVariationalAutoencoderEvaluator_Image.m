classdef NNVariationalAutoencoderEvaluator_Image < NNVariationalAutoencoderEvaluator
	%NNVariationalAutoencoderEvaluator_Image evaluates the performance of a trained neural network model with a dataset.
	% It is a subclass of <a href="matlab:help NNVariationalAutoencoderEvaluator">NNVariationalAutoencoderEvaluator</a>.
	%
	% A neural network evaluator (NNEvaluator) evaluates the performance of a neural network model with a specific dataset.
	% Instances of this class should not be created. Use one of its subclasses instead.
	% Its subclasses shall be specifically designed to cater to different evaluation cases such as a classification task, a regression task, or a data generation task.
	%
	% NNVariationalAutoencoderEvaluator_Image methods (constructor):
	%  NNVariationalAutoencoderEvaluator_Image - constructor
	%
	% NNVariationalAutoencoderEvaluator_Image methods:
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
	% NNVariationalAutoencoderEvaluator_Image methods (display):
	%  tostring - string with information about the neural network evaluator
	%  disp - displays information about the neural network evaluator
	%  tree - displays the tree of the neural network evaluator
	%
	% NNVariationalAutoencoderEvaluator_Image methods (miscellanea):
	%  getNoValue - returns a pointer to a persistent instance of NoValue
	%               Use it as Element.getNoValue()
	%  getCallback - returns the callback to a property
	%  isequal - determines whether two neural network evaluator are equal (values, locked)
	%  getElementList - returns a list with all subelements
	%  copy - copies the neural network evaluator
	%
	% NNVariationalAutoencoderEvaluator_Image methods (save/load, Static):
	%  save - saves BRAPH2 neural network evaluator as b2 file
	%  load - loads a BRAPH2 neural network evaluator from a b2 file
	%
	% NNVariationalAutoencoderEvaluator_Image method (JSON encode):
	%  encodeJSON - returns a JSON string encoding the neural network evaluator
	%
	% NNVariationalAutoencoderEvaluator_Image method (JSON decode, Static):
	%   decodeJSON - returns a JSON string encoding the neural network evaluator
	%
	% NNVariationalAutoencoderEvaluator_Image methods (inspection, Static):
	%  getClass - returns the class of the neural network evaluator
	%  getSubclasses - returns all subclasses of NNVariationalAutoencoderEvaluator_Image
	%  getProps - returns the property list of the neural network evaluator
	%  getPropNumber - returns the property number of the neural network evaluator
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
	% NNVariationalAutoencoderEvaluator_Image methods (GUI):
	%  getPanelProp - returns a prop panel
	%
	% NNVariationalAutoencoderEvaluator_Image methods (GUI, Static):
	%  getGUIMenuImport - returns the importer menu
	%  getGUIMenuExport - returns the exporter menu
	%
	% NNVariationalAutoencoderEvaluator_Image methods (category, Static):
	%  getCategories - returns the list of categories
	%  getCategoryNumber - returns the number of categories
	%  existsCategory - returns whether a category exists/error
	%  getCategoryTag - returns the tag of a category
	%  getCategoryName - returns the name of a category
	%  getCategoryDescription - returns the description of a category
	%
	% NNVariationalAutoencoderEvaluator_Image methods (format, Static):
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
	% To print full list of constants, click here <a href="matlab:metaclass = ?NNVariationalAutoencoderEvaluator_Image; properties = metaclass.PropertyList;for i = 1:1:length(properties), if properties(i).Constant, disp([properties(i).Name newline() tostring(properties(i).DefaultValue) newline()]), end, end">NNVariationalAutoencoderEvaluator_Image constants</a>.
	%
	%
	% See also NNDataPoint, NNDataset, NNBase.
	%
	% BUILD BRAPH2 BRAPH2.BUILD class_name 1
	
	properties (Constant) % properties
		PLOT_LATENT_CONTINUITY = NNVariationalAutoencoderEvaluator.getPropNumber() + 1;
		PLOT_LATENT_CONTINUITY_TAG = 'PLOT_LATENT_CONTINUITY';
		PLOT_LATENT_CONTINUITY_CATEGORY = Category.QUERY;
		PLOT_LATENT_CONTINUITY_FORMAT = Format.EMPTY;
	end
	methods % constructor
		function nne = NNVariationalAutoencoderEvaluator_Image(varargin)
			%NNVariationalAutoencoderEvaluator_Image() creates a neural network evaluator.
			%
			% NNVariationalAutoencoderEvaluator_Image(PROP, VALUE, ...) with property PROP initialized to VALUE.
			%
			% NNVariationalAutoencoderEvaluator_Image(TAG, VALUE, ...) with property TAG set to VALUE.
			%
			% Multiple properties can be initialized at once identifying
			%  them with either property numbers (PROP) or tags (TAG).
			%
			%
			% See also Category, Format.
			
			nne = nne@NNVariationalAutoencoderEvaluator(varargin{:});
		end
	end
	methods (Static) % inspection
		function build = getBuild()
			%GETBUILD returns the build of the neural network evaluator.
			%
			% BUILD = NNVariationalAutoencoderEvaluator_Image.GETBUILD() returns the build of 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Alternative forms to call this method are:
			%  BUILD = NNE.GETBUILD() returns the build of the neural network evaluator NNE.
			%  BUILD = Element.GETBUILD(NNE) returns the build of 'NNE'.
			%  BUILD = Element.GETBUILD('NNVariationalAutoencoderEvaluator_Image') returns the build of 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Note that the Element.GETBUILD(NNE) and Element.GETBUILD('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			
			build = 1;
		end
		function nne_class = getClass()
			%GETCLASS returns the class of the neural network evaluator.
			%
			% CLASS = NNVariationalAutoencoderEvaluator_Image.GETCLASS() returns the class 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Alternative forms to call this method are:
			%  CLASS = NNE.GETCLASS() returns the class of the neural network evaluator NNE.
			%  CLASS = Element.GETCLASS(NNE) returns the class of 'NNE'.
			%  CLASS = Element.GETCLASS('NNVariationalAutoencoderEvaluator_Image') returns 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Note that the Element.GETCLASS(NNE) and Element.GETCLASS('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			
			nne_class = 'NNVariationalAutoencoderEvaluator_Image';
		end
		function subclass_list = getSubclasses()
			%GETSUBCLASSES returns all subclasses of the neural network evaluator.
			%
			% LIST = NNVariationalAutoencoderEvaluator_Image.GETSUBCLASSES() returns all subclasses of 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Alternative forms to call this method are:
			%  LIST = NNE.GETSUBCLASSES() returns all subclasses of the neural network evaluator NNE.
			%  LIST = Element.GETSUBCLASSES(NNE) returns all subclasses of 'NNE'.
			%  LIST = Element.GETSUBCLASSES('NNVariationalAutoencoderEvaluator_Image') returns all subclasses of 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Note that the Element.GETSUBCLASSES(NNE) and Element.GETSUBCLASSES('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also subclasses.
			
			subclass_list = subclasses('NNVariationalAutoencoderEvaluator_Image', [], [], true);
		end
		function prop_list = getProps(category)
			%GETPROPS returns the property list of neural network evaluator.
			%
			% PROPS = NNVariationalAutoencoderEvaluator_Image.GETPROPS() returns the property list of neural network evaluator
			%  as a row vector.
			%
			% PROPS = NNVariationalAutoencoderEvaluator_Image.GETPROPS(CATEGORY) returns the property list 
			%  of category CATEGORY.
			%
			% Alternative forms to call this method are:
			%  PROPS = NNE.GETPROPS([CATEGORY]) returns the property list of the neural network evaluator NNE.
			%  PROPS = Element.GETPROPS(NNE[, CATEGORY]) returns the property list of 'NNE'.
			%  PROPS = Element.GETPROPS('NNVariationalAutoencoderEvaluator_Image'[, CATEGORY]) returns the property list of 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Note that the Element.GETPROPS(NNE) and Element.GETPROPS('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getPropNumber, Category.
			
			if nargin == 0
				prop_list = [ ...
					NNVariationalAutoencoderEvaluator.getProps() ...
						NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY ...
						];
				return
			end
			
			switch category
				case Category.CONSTANT
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.CONSTANT) ...
						];
				case Category.METADATA
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.METADATA) ...
						];
				case Category.PARAMETER
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.PARAMETER) ...
						];
				case Category.DATA
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.DATA) ...
						];
				case Category.RESULT
					prop_list = [
						NNVariationalAutoencoderEvaluator.getProps(Category.RESULT) ...
						];
				case Category.QUERY
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.QUERY) ...
						NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY ...
						];
				case Category.EVANESCENT
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.EVANESCENT) ...
						];
				case Category.FIGURE
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.FIGURE) ...
						];
				case Category.GUI
					prop_list = [ ...
						NNVariationalAutoencoderEvaluator.getProps(Category.GUI) ...
						];
			end
		end
		function prop_number = getPropNumber(varargin)
			%GETPROPNUMBER returns the property number of neural network evaluator.
			%
			% N = NNVariationalAutoencoderEvaluator_Image.GETPROPNUMBER() returns the property number of neural network evaluator.
			%
			% N = NNVariationalAutoencoderEvaluator_Image.GETPROPNUMBER(CATEGORY) returns the property number of neural network evaluator
			%  of category CATEGORY
			%
			% Alternative forms to call this method are:
			%  N = NNE.GETPROPNUMBER([CATEGORY]) returns the property number of the neural network evaluator NNE.
			%  N = Element.GETPROPNUMBER(NNE) returns the property number of 'NNE'.
			%  N = Element.GETPROPNUMBER('NNVariationalAutoencoderEvaluator_Image') returns the property number of 'NNVariationalAutoencoderEvaluator_Image'.
			%
			% Note that the Element.GETPROPNUMBER(NNE) and Element.GETPROPNUMBER('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getProps, Category.
			
			prop_number = numel(NNVariationalAutoencoderEvaluator_Image.getProps(varargin{:}));
		end
		function check_out = existsProp(prop)
			%EXISTSPROP checks whether property exists in neural network evaluator/error.
			%
			% CHECK = NNVariationalAutoencoderEvaluator_Image.EXISTSPROP(PROP) checks whether the property PROP exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = NNE.EXISTSPROP(PROP) checks whether PROP exists for NNE.
			%  CHECK = Element.EXISTSPROP(NNE, PROP) checks whether PROP exists for NNE.
			%  CHECK = Element.EXISTSPROP(NNVariationalAutoencoderEvaluator_Image, PROP) checks whether PROP exists for NNVariationalAutoencoderEvaluator_Image.
			%
			% Element.EXISTSPROP(PROP) throws an error if the PROP does NOT exist.
			%  Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%
			% Alternative forms to call this method are:
			%  NNE.EXISTSPROP(PROP) throws error if PROP does NOT exist for NNE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%  Element.EXISTSPROP(NNE, PROP) throws error if PROP does NOT exist for NNE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%  Element.EXISTSPROP(NNVariationalAutoencoderEvaluator_Image, PROP) throws error if PROP does NOT exist for NNVariationalAutoencoderEvaluator_Image.
			%   Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%
			% Note that the Element.EXISTSPROP(NNE) and Element.EXISTSPROP('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			check = any(prop == NNVariationalAutoencoderEvaluator_Image.getProps());
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNVariationalAutoencoderEvaluator_Image:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNVariationalAutoencoderEvaluator_Image:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(prop, 100, ' ...') ' is not a valid prop for NNVariationalAutoencoderEvaluator_Image.'] ...
					)
			end
		end
		function check_out = existsTag(tag)
			%EXISTSTAG checks whether tag exists in neural network evaluator/error.
			%
			% CHECK = NNVariationalAutoencoderEvaluator_Image.EXISTSTAG(TAG) checks whether a property with tag TAG exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = NNE.EXISTSTAG(TAG) checks whether TAG exists for NNE.
			%  CHECK = Element.EXISTSTAG(NNE, TAG) checks whether TAG exists for NNE.
			%  CHECK = Element.EXISTSTAG(NNVariationalAutoencoderEvaluator_Image, TAG) checks whether TAG exists for NNVariationalAutoencoderEvaluator_Image.
			%
			% Element.EXISTSTAG(TAG) throws an error if the TAG does NOT exist.
			%  Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%
			% Alternative forms to call this method are:
			%  NNE.EXISTSTAG(TAG) throws error if TAG does NOT exist for NNE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%  Element.EXISTSTAG(NNE, TAG) throws error if TAG does NOT exist for NNE.
			%   Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%  Element.EXISTSTAG(NNVariationalAutoencoderEvaluator_Image, TAG) throws error if TAG does NOT exist for NNVariationalAutoencoderEvaluator_Image.
			%   Error id: [BRAPH2:NNVariationalAutoencoderEvaluator_Image:WrongInput]
			%
			% Note that the Element.EXISTSTAG(NNE) and Element.EXISTSTAG('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			nnvariationalautoencoderevaluator_image_tag_list = cellfun(@(x) NNVariationalAutoencoderEvaluator_Image.getPropTag(x), num2cell(NNVariationalAutoencoderEvaluator_Image.getProps()), 'UniformOutput', false);
			check = any(strcmp(tag, nnvariationalautoencoderevaluator_image_tag_list));
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNVariationalAutoencoderEvaluator_Image:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNVariationalAutoencoderEvaluator_Image:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tag ' is not a valid tag for NNVariationalAutoencoderEvaluator_Image.'] ...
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
			%  PROPERTY = NNE.GETPROPPROP(POINTER) returns property number of POINTER of NNE.
			%  PROPERTY = Element.GETPROPPROP(NNVariationalAutoencoderEvaluator_Image, POINTER) returns property number of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  PROPERTY = NNE.GETPROPPROP(NNVariationalAutoencoderEvaluator_Image, POINTER) returns property number of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPPROP(NNE) and Element.GETPROPPROP('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getPropFormat, getPropTag, getPropCategory, getPropDescription,
			%  getPropSettings, getPropDefault, checkProp.
			
			if ischar(pointer)
				nnvariationalautoencoderevaluator_image_tag_list = cellfun(@(x) NNVariationalAutoencoderEvaluator_Image.getPropTag(x), num2cell(NNVariationalAutoencoderEvaluator_Image.getProps()), 'UniformOutput', false);
				prop = find(strcmp(pointer, nnvariationalautoencoderevaluator_image_tag_list)); % tag = pointer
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
			%  TAG = NNE.GETPROPTAG(POINTER) returns tag of POINTER of NNE.
			%  TAG = Element.GETPROPTAG(NNVariationalAutoencoderEvaluator_Image, POINTER) returns tag of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  TAG = NNE.GETPROPTAG(NNVariationalAutoencoderEvaluator_Image, POINTER) returns tag of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPTAG(NNE) and Element.GETPROPTAG('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropSettings, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			if ischar(pointer)
				tag = pointer;
			else % numeric
				prop = pointer;
				
				switch prop
					case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY
						tag = NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY_TAG;
					otherwise
						tag = getPropTag@NNVariationalAutoencoderEvaluator(prop);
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
			%  CATEGORY = NNE.GETPROPCATEGORY(POINTER) returns category of POINTER of NNE.
			%  CATEGORY = Element.GETPROPCATEGORY(NNVariationalAutoencoderEvaluator_Image, POINTER) returns category of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  CATEGORY = NNE.GETPROPCATEGORY(NNVariationalAutoencoderEvaluator_Image, POINTER) returns category of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPCATEGORY(NNE) and Element.GETPROPCATEGORY('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also Category, getPropProp, getPropTag, getPropSettings,
			%  getPropFormat, getPropDescription, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY
					prop_category = NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY_CATEGORY;
				otherwise
					prop_category = getPropCategory@NNVariationalAutoencoderEvaluator(prop);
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
			%  FORMAT = NNE.GETPROPFORMAT(POINTER) returns format of POINTER of NNE.
			%  FORMAT = Element.GETPROPFORMAT(NNVariationalAutoencoderEvaluator_Image, POINTER) returns format of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  FORMAT = NNE.GETPROPFORMAT(NNVariationalAutoencoderEvaluator_Image, POINTER) returns format of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPFORMAT(NNE) and Element.GETPROPFORMAT('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropCategory,
			%  getPropDescription, getPropSettings, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY
					prop_format = NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY_FORMAT;
				otherwise
					prop_format = getPropFormat@NNVariationalAutoencoderEvaluator(prop);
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
			%  DESCRIPTION = NNE.GETPROPDESCRIPTION(POINTER) returns description of POINTER of NNE.
			%  DESCRIPTION = Element.GETPROPDESCRIPTION(NNVariationalAutoencoderEvaluator_Image, POINTER) returns description of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  DESCRIPTION = NNE.GETPROPDESCRIPTION(NNVariationalAutoencoderEvaluator_Image, POINTER) returns description of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPDESCRIPTION(NNE) and Element.GETPROPDESCRIPTION('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory,
			%  getPropFormat, getPropSettings, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY
					prop_description = 'PLOT_LATENT_CONTINUITY (query, empty) is to plot latetn representations.';
				case NNVariationalAutoencoderEvaluator_Image.ELCLASS
					prop_description = 'ELCLASS (constant, string) is the class of the evaluator of the neural network analysis.';
				case NNVariationalAutoencoderEvaluator_Image.NAME
					prop_description = 'NAME (constant, string) is the name of the evaluator for the neural network analysis.';
				case NNVariationalAutoencoderEvaluator_Image.DESCRIPTION
					prop_description = 'DESCRIPTION (constant, string) is the description of the evaluator for the neural network analysis.';
				case NNVariationalAutoencoderEvaluator_Image.TEMPLATE
					prop_description = 'TEMPLATE (parameter, item) is the template of the evaluator for the neural network analysis.';
				case NNVariationalAutoencoderEvaluator_Image.ID
					prop_description = 'ID (data, string) is a few-letter code for the evaluator for the neural network analysis.';
				case NNVariationalAutoencoderEvaluator_Image.LABEL
					prop_description = 'LABEL (metadata, string) is an extended label of the evaluator for the neural network analysis.';
				case NNVariationalAutoencoderEvaluator_Image.NOTES
					prop_description = 'NOTES (metadata, string) are some specific notes about the evaluator for the neural network analysis.';
				otherwise
					prop_description = getPropDescription@NNVariationalAutoencoderEvaluator(prop);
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
			%  SETTINGS = NNE.GETPROPSETTINGS(POINTER) returns settings of POINTER of NNE.
			%  SETTINGS = Element.GETPROPSETTINGS(NNVariationalAutoencoderEvaluator_Image, POINTER) returns settings of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  SETTINGS = NNE.GETPROPSETTINGS(NNVariationalAutoencoderEvaluator_Image, POINTER) returns settings of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPSETTINGS(NNE) and Element.GETPROPSETTINGS('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY
					prop_settings = Format.getFormatSettings(Format.EMPTY);
				case NNVariationalAutoencoderEvaluator_Image.TEMPLATE
					prop_settings = 'NNVariationalAutoencoderEvaluator_Image';
				otherwise
					prop_settings = getPropSettings@NNVariationalAutoencoderEvaluator(prop);
			end
		end
		function prop_default = getPropDefault(pointer)
			%GETPROPDEFAULT returns the default value of a property.
			%
			% DEFAULT = NNVariationalAutoencoderEvaluator_Image.GETPROPDEFAULT(PROP) returns the default 
			%  value of the property PROP.
			%
			% DEFAULT = NNVariationalAutoencoderEvaluator_Image.GETPROPDEFAULT(TAG) returns the default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = NNE.GETPROPDEFAULT(POINTER) returns the default value of POINTER of NNE.
			%  DEFAULT = Element.GETPROPDEFAULT(NNVariationalAutoencoderEvaluator_Image, POINTER) returns the default value of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  DEFAULT = NNE.GETPROPDEFAULT(NNVariationalAutoencoderEvaluator_Image, POINTER) returns the default value of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPDEFAULT(NNE) and Element.GETPROPDEFAULT('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also getPropDefaultConditioned, getPropProp, getPropTag, getPropSettings, 
			%  getPropCategory, getPropFormat, getPropDescription, checkProp.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY
					prop_default = Format.getFormatDefault(Format.EMPTY, NNVariationalAutoencoderEvaluator_Image.getPropSettings(prop));
				case NNVariationalAutoencoderEvaluator_Image.ELCLASS
					prop_default = 'NNVariationalAutoencoderEvaluator_Image';
				case NNVariationalAutoencoderEvaluator_Image.NAME
					prop_default = 'Neural Network Evaluator';
				case NNVariationalAutoencoderEvaluator_Image.DESCRIPTION
					prop_default = 'A neural network evaluator (NNEvaluator) evaluates the performance of a neural network model with a specific dataset. Instances of this class should not be created. Use one of its subclasses instead. Its subclasses shall be specifically designed to cater to different evaluation cases such as a classification task, a regression task, or a data generation task.';
				case NNVariationalAutoencoderEvaluator_Image.TEMPLATE
					prop_default = Format.getFormatDefault(Format.ITEM, NNVariationalAutoencoderEvaluator_Image.getPropSettings(prop));
				case NNVariationalAutoencoderEvaluator_Image.ID
					prop_default = 'NNEvaluator ID';
				case NNVariationalAutoencoderEvaluator_Image.LABEL
					prop_default = 'NNEvaluator label';
				case NNVariationalAutoencoderEvaluator_Image.NOTES
					prop_default = 'NNEvaluator notes';
				otherwise
					prop_default = getPropDefault@NNVariationalAutoencoderEvaluator(prop);
			end
		end
		function prop_default = getPropDefaultConditioned(pointer)
			%GETPROPDEFAULTCONDITIONED returns the conditioned default value of a property.
			%
			% DEFAULT = NNVariationalAutoencoderEvaluator_Image.GETPROPDEFAULTCONDITIONED(PROP) returns the conditioned default 
			%  value of the property PROP.
			%
			% DEFAULT = NNVariationalAutoencoderEvaluator_Image.GETPROPDEFAULTCONDITIONED(TAG) returns the conditioned default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = NNE.GETPROPDEFAULTCONDITIONED(POINTER) returns the conditioned default value of POINTER of NNE.
			%  DEFAULT = Element.GETPROPDEFAULTCONDITIONED(NNVariationalAutoencoderEvaluator_Image, POINTER) returns the conditioned default value of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%  DEFAULT = NNE.GETPROPDEFAULTCONDITIONED(NNVariationalAutoencoderEvaluator_Image, POINTER) returns the conditioned default value of POINTER of NNVariationalAutoencoderEvaluator_Image.
			%
			% Note that the Element.GETPROPDEFAULTCONDITIONED(NNE) and Element.GETPROPDEFAULTCONDITIONED('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also conditioning, getPropDefault, getPropProp, getPropTag, 
			%  getPropSettings, getPropCategory, getPropFormat, getPropDescription, 
			%  checkProp.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			prop_default = NNVariationalAutoencoderEvaluator_Image.conditioning(prop, NNVariationalAutoencoderEvaluator_Image.getPropDefault(prop));
		end
	end
	methods (Static) % checkProp
		function prop_check = checkProp(pointer, value)
			%CHECKPROP checks whether a value has the correct format/error.
			%
			% CHECK = NNE.CHECKPROP(POINTER, VALUE) checks whether
			%  VALUE is an acceptable value for the format of the property
			%  POINTER (POINTER = PROP or TAG).
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  CHECK = NNE.CHECKPROP(POINTER, VALUE) checks VALUE format for PROP of NNE.
			%  CHECK = Element.CHECKPROP(NNVariationalAutoencoderEvaluator_Image, PROP, VALUE) checks VALUE format for PROP of NNVariationalAutoencoderEvaluator_Image.
			%  CHECK = NNE.CHECKPROP(NNVariationalAutoencoderEvaluator_Image, PROP, VALUE) checks VALUE format for PROP of NNVariationalAutoencoderEvaluator_Image.
			% 
			% NNE.CHECKPROP(POINTER, VALUE) throws an error if VALUE is
			%  NOT an acceptable value for the format of the property POINTER.
			%  Error id: €BRAPH2.STR€:NNVariationalAutoencoderEvaluator_Image:€BRAPH2.WRONG_INPUT€
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  NNE.CHECKPROP(POINTER, VALUE) throws error if VALUE has not a valid format for PROP of NNE.
			%   Error id: €BRAPH2.STR€:NNVariationalAutoencoderEvaluator_Image:€BRAPH2.WRONG_INPUT€
			%  Element.CHECKPROP(NNVariationalAutoencoderEvaluator_Image, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNVariationalAutoencoderEvaluator_Image.
			%   Error id: €BRAPH2.STR€:NNVariationalAutoencoderEvaluator_Image:€BRAPH2.WRONG_INPUT€
			%  NNE.CHECKPROP(NNVariationalAutoencoderEvaluator_Image, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNVariationalAutoencoderEvaluator_Image.
			%   Error id: €BRAPH2.STR€:NNVariationalAutoencoderEvaluator_Image:€BRAPH2.WRONG_INPUT€]
			% 
			% Note that the Element.CHECKPROP(NNE) and Element.CHECKPROP('NNVariationalAutoencoderEvaluator_Image')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropSettings,
			% getPropCategory, getPropFormat, getPropDescription, getPropDefault.
			
			prop = NNVariationalAutoencoderEvaluator_Image.getPropProp(pointer);
			
			switch prop
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY % __NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY__
					check = Format.checkFormat(Format.EMPTY, value, NNVariationalAutoencoderEvaluator_Image.getPropSettings(prop));
				case NNVariationalAutoencoderEvaluator_Image.TEMPLATE % __NNVariationalAutoencoderEvaluator_Image.TEMPLATE__
					check = Format.checkFormat(Format.ITEM, value, NNVariationalAutoencoderEvaluator_Image.getPropSettings(prop));
				otherwise
					if prop <= NNVariationalAutoencoderEvaluator.getPropNumber()
						check = checkProp@NNVariationalAutoencoderEvaluator(prop, value);
					end
			end
			
			if nargout == 1
				prop_check = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNVariationalAutoencoderEvaluator_Image:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNVariationalAutoencoderEvaluator_Image:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(value, 100, ' ...') ' is not a valid property ' NNVariationalAutoencoderEvaluator_Image.getPropTag(prop) ' (' NNVariationalAutoencoderEvaluator_Image.getFormatTag(NNVariationalAutoencoderEvaluator_Image.getPropFormat(prop)) ').'] ...
					)
			end
		end
	end
	methods (Access=protected) % calculate value
		function value = calculateValue(nne, prop, varargin)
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
				case NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY % __NNVariationalAutoencoderEvaluator_Image.PLOT_LATENT_CONTINUITY__
					nnvae = nne.get('NN');
					if strcmp(class(nnvae), 'NNBase')
					    value = [];
					    return
					end
					netD = nnvae.get('DECODER');
					n = 20;
					figsize = 15;
					
					% Display an n x n 2D manifold of data points
					digit_size = 28;
					scale = 1.0;
					
					% Initialize the figure
					figure = zeros(digit_size * n, digit_size * n);
					
					% Linearly spaced coordinates corresponding to the 2D plot
					% of data points in the latent space
					grid_x = linspace(-scale, scale, n);
					grid_y = linspace(-scale, scale, n);
					
					% Reverse grid_y to match the original Python code
					grid_y = flip(grid_y);
					
					for i = 1:n
					    for j = 1:n
					        z_sample = [grid_x(j); grid_y(i)];
					        z_sample = dlarray(z_sample,"CB");
					        x_decoded = predict(netD, z_sample);
					        digit = reshape(x_decoded, digit_size, digit_size);
					        figure(1 + (i - 1) * digit_size:i * digit_size, 1 + (j - 1) * digit_size:j * digit_size) = digit;
					    end
					end
					
					% Create the figure
					
					start_range = digit_size / 2;
					end_range = n * digit_size + start_range;
					pixel_range = start_range:digit_size:end_range;
					sample_range_x = round(grid_x, 1);
					sample_range_y = round(grid_y, 1);
					
					xticks(pixel_range);
					xticklabels(sample_range_x);
					yticks(pixel_range);
					yticklabels(sample_range_y);
					xlabel('z[0]');
					ylabel('z[1]');
					imagesc(figure);
					colormap('gray');
					
					% Display the plot
					axis equal;
					axis tight;
					axis off;
					
					% Show the figure
					set(gcf, 'Color', 'w');
					drawnow;
					value = [];
					
				otherwise
					if prop <= NNVariationalAutoencoderEvaluator.getPropNumber()
						value = calculateValue@NNVariationalAutoencoderEvaluator(nne, prop, varargin{:});
					else
						value = calculateValue@Element(nne, prop, varargin{:});
					end
			end
			
		end
	end
end
