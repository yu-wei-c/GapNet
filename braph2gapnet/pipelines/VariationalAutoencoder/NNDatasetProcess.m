classdef NNDatasetProcess < ConcreteElement
	%NNDatasetProcess processes raw data into a neural network datasets.
	% It is a subclass of <a href="matlab:help ConcreteElement">ConcreteElement</a>.
	%
	% A dataset process (NNDatasetProcess) processes the raw data into a neural network dataset. 
	%  The resulting neural network dataset contains all the datapoints from the raw data, along with its corresponding labels.
	%  Instances of this class should not be created. Use one of its subclasses instead.
	%
	% NNDatasetProcess methods (constructor):
	%  NNDatasetProcess - constructor
	%
	% NNDatasetProcess methods:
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
	% NNDatasetProcess methods (display):
	%  tostring - string with information about the processing for a neural network data
	%  disp - displays information about the processing for a neural network data
	%  tree - displays the tree of the processing for a neural network data
	%
	% NNDatasetProcess methods (miscellanea):
	%  getNoValue - returns a pointer to a persistent instance of NoValue
	%               Use it as Element.getNoValue()
	%  getCallback - returns the callback to a property
	%  isequal - determines whether two processing for a neural network data are equal (values, locked)
	%  getElementList - returns a list with all subelements
	%  copy - copies the processing for a neural network data
	%
	% NNDatasetProcess methods (save/load, Static):
	%  save - saves BRAPH2 processing for a neural network data as b2 file
	%  load - loads a BRAPH2 processing for a neural network data from a b2 file
	%
	% NNDatasetProcess method (JSON encode):
	%  encodeJSON - returns a JSON string encoding the processing for a neural network data
	%
	% NNDatasetProcess method (JSON decode, Static):
	%   decodeJSON - returns a JSON string encoding the processing for a neural network data
	%
	% NNDatasetProcess methods (inspection, Static):
	%  getClass - returns the class of the processing for a neural network data
	%  getSubclasses - returns all subclasses of NNDatasetProcess
	%  getProps - returns the property list of the processing for a neural network data
	%  getPropNumber - returns the property number of the processing for a neural network data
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
	% NNDatasetProcess methods (GUI):
	%  getPanelProp - returns a prop panel
	%
	% NNDatasetProcess methods (GUI, Static):
	%  getGUIMenuImport - returns the importer menu
	%  getGUIMenuExport - returns the exporter menu
	%
	% NNDatasetProcess methods (category, Static):
	%  getCategories - returns the list of categories
	%  getCategoryNumber - returns the number of categories
	%  existsCategory - returns whether a category exists/error
	%  getCategoryTag - returns the tag of a category
	%  getCategoryName - returns the name of a category
	%  getCategoryDescription - returns the description of a category
	%
	% NNDatasetProcess methods (format, Static):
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
	% To print full list of constants, click here <a href="matlab:metaclass = ?NNDatasetProcess; properties = metaclass.PropertyList;for i = 1:1:length(properties), if properties(i).Constant, disp([properties(i).Name newline() tostring(properties(i).DefaultValue) newline()]), end, end">NNDatasetProcess constants</a>.
	%
	%
	% See also NNDataset, NNDataPoint.
	%
	% BUILD BRAPH2 BRAPH2.BUILD class_name 1
	
	properties (Constant) % properties
		D = ConcreteElement.getPropNumber() + 1;
		D_TAG = 'D';
		D_CATEGORY = Category.RESULT;
		D_FORMAT = Format.ITEM;
	end
	methods % constructor
		function dtran = NNDatasetProcess(varargin)
			%NNDatasetProcess() creates a processing for a neural network data.
			%
			% NNDatasetProcess(PROP, VALUE, ...) with property PROP initialized to VALUE.
			%
			% NNDatasetProcess(TAG, VALUE, ...) with property TAG set to VALUE.
			%
			% Multiple properties can be initialized at once identifying
			%  them with either property numbers (PROP) or tags (TAG).
			%
			%
			% See also Category, Format.
			
			dtran = dtran@ConcreteElement(varargin{:});
		end
	end
	methods (Static) % inspection
		function build = getBuild()
			%GETBUILD returns the build of the processing for a neural network data.
			%
			% BUILD = NNDatasetProcess.GETBUILD() returns the build of 'NNDatasetProcess'.
			%
			% Alternative forms to call this method are:
			%  BUILD = DTRAN.GETBUILD() returns the build of the processing for a neural network data DTRAN.
			%  BUILD = Element.GETBUILD(DTRAN) returns the build of 'DTRAN'.
			%  BUILD = Element.GETBUILD('NNDatasetProcess') returns the build of 'NNDatasetProcess'.
			%
			% Note that the Element.GETBUILD(DTRAN) and Element.GETBUILD('NNDatasetProcess')
			%  are less computationally efficient.
			
			build = 1;
		end
		function dtran_class = getClass()
			%GETCLASS returns the class of the processing for a neural network data.
			%
			% CLASS = NNDatasetProcess.GETCLASS() returns the class 'NNDatasetProcess'.
			%
			% Alternative forms to call this method are:
			%  CLASS = DTRAN.GETCLASS() returns the class of the processing for a neural network data DTRAN.
			%  CLASS = Element.GETCLASS(DTRAN) returns the class of 'DTRAN'.
			%  CLASS = Element.GETCLASS('NNDatasetProcess') returns 'NNDatasetProcess'.
			%
			% Note that the Element.GETCLASS(DTRAN) and Element.GETCLASS('NNDatasetProcess')
			%  are less computationally efficient.
			
			dtran_class = 'NNDatasetProcess';
		end
		function subclass_list = getSubclasses()
			%GETSUBCLASSES returns all subclasses of the processing for a neural network data.
			%
			% LIST = NNDatasetProcess.GETSUBCLASSES() returns all subclasses of 'NNDatasetProcess'.
			%
			% Alternative forms to call this method are:
			%  LIST = DTRAN.GETSUBCLASSES() returns all subclasses of the processing for a neural network data DTRAN.
			%  LIST = Element.GETSUBCLASSES(DTRAN) returns all subclasses of 'DTRAN'.
			%  LIST = Element.GETSUBCLASSES('NNDatasetProcess') returns all subclasses of 'NNDatasetProcess'.
			%
			% Note that the Element.GETSUBCLASSES(DTRAN) and Element.GETSUBCLASSES('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also subclasses.
			
			subclass_list = subclasses('NNDatasetProcess', [], [], true);
		end
		function prop_list = getProps(category)
			%GETPROPS returns the property list of processing for a neural network data.
			%
			% PROPS = NNDatasetProcess.GETPROPS() returns the property list of processing for a neural network data
			%  as a row vector.
			%
			% PROPS = NNDatasetProcess.GETPROPS(CATEGORY) returns the property list 
			%  of category CATEGORY.
			%
			% Alternative forms to call this method are:
			%  PROPS = DTRAN.GETPROPS([CATEGORY]) returns the property list of the processing for a neural network data DTRAN.
			%  PROPS = Element.GETPROPS(DTRAN[, CATEGORY]) returns the property list of 'DTRAN'.
			%  PROPS = Element.GETPROPS('NNDatasetProcess'[, CATEGORY]) returns the property list of 'NNDatasetProcess'.
			%
			% Note that the Element.GETPROPS(DTRAN) and Element.GETPROPS('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getPropNumber, Category.
			
			if nargin == 0
				prop_list = [ ...
					ConcreteElement.getProps() ...
						NNDatasetProcess.D ...
						];
				return
			end
			
			switch category
				case Category.CONSTANT
					prop_list = [ ...
						ConcreteElement.getProps(Category.CONSTANT) ...
						];
				case Category.METADATA
					prop_list = [ ...
						ConcreteElement.getProps(Category.METADATA) ...
						];
				case Category.PARAMETER
					prop_list = [ ...
						ConcreteElement.getProps(Category.PARAMETER) ...
						];
				case Category.DATA
					prop_list = [ ...
						ConcreteElement.getProps(Category.DATA) ...
						];
				case Category.RESULT
					prop_list = [
						ConcreteElement.getProps(Category.RESULT) ...
						NNDatasetProcess.D ...
						];
				case Category.QUERY
					prop_list = [ ...
						ConcreteElement.getProps(Category.QUERY) ...
						];
				case Category.EVANESCENT
					prop_list = [ ...
						ConcreteElement.getProps(Category.EVANESCENT) ...
						];
				case Category.FIGURE
					prop_list = [ ...
						ConcreteElement.getProps(Category.FIGURE) ...
						];
				case Category.GUI
					prop_list = [ ...
						ConcreteElement.getProps(Category.GUI) ...
						];
			end
		end
		function prop_number = getPropNumber(varargin)
			%GETPROPNUMBER returns the property number of processing for a neural network data.
			%
			% N = NNDatasetProcess.GETPROPNUMBER() returns the property number of processing for a neural network data.
			%
			% N = NNDatasetProcess.GETPROPNUMBER(CATEGORY) returns the property number of processing for a neural network data
			%  of category CATEGORY
			%
			% Alternative forms to call this method are:
			%  N = DTRAN.GETPROPNUMBER([CATEGORY]) returns the property number of the processing for a neural network data DTRAN.
			%  N = Element.GETPROPNUMBER(DTRAN) returns the property number of 'DTRAN'.
			%  N = Element.GETPROPNUMBER('NNDatasetProcess') returns the property number of 'NNDatasetProcess'.
			%
			% Note that the Element.GETPROPNUMBER(DTRAN) and Element.GETPROPNUMBER('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getProps, Category.
			
			prop_number = numel(NNDatasetProcess.getProps(varargin{:}));
		end
		function check_out = existsProp(prop)
			%EXISTSPROP checks whether property exists in processing for a neural network data/error.
			%
			% CHECK = NNDatasetProcess.EXISTSPROP(PROP) checks whether the property PROP exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = DTRAN.EXISTSPROP(PROP) checks whether PROP exists for DTRAN.
			%  CHECK = Element.EXISTSPROP(DTRAN, PROP) checks whether PROP exists for DTRAN.
			%  CHECK = Element.EXISTSPROP(NNDatasetProcess, PROP) checks whether PROP exists for NNDatasetProcess.
			%
			% Element.EXISTSPROP(PROP) throws an error if the PROP does NOT exist.
			%  Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%
			% Alternative forms to call this method are:
			%  DTRAN.EXISTSPROP(PROP) throws error if PROP does NOT exist for DTRAN.
			%   Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%  Element.EXISTSPROP(DTRAN, PROP) throws error if PROP does NOT exist for DTRAN.
			%   Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%  Element.EXISTSPROP(NNDatasetProcess, PROP) throws error if PROP does NOT exist for NNDatasetProcess.
			%   Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%
			% Note that the Element.EXISTSPROP(DTRAN) and Element.EXISTSPROP('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			check = any(prop == NNDatasetProcess.getProps());
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNDatasetProcess:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNDatasetProcess:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(prop, 100, ' ...') ' is not a valid prop for NNDatasetProcess.'] ...
					)
			end
		end
		function check_out = existsTag(tag)
			%EXISTSTAG checks whether tag exists in processing for a neural network data/error.
			%
			% CHECK = NNDatasetProcess.EXISTSTAG(TAG) checks whether a property with tag TAG exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = DTRAN.EXISTSTAG(TAG) checks whether TAG exists for DTRAN.
			%  CHECK = Element.EXISTSTAG(DTRAN, TAG) checks whether TAG exists for DTRAN.
			%  CHECK = Element.EXISTSTAG(NNDatasetProcess, TAG) checks whether TAG exists for NNDatasetProcess.
			%
			% Element.EXISTSTAG(TAG) throws an error if the TAG does NOT exist.
			%  Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%
			% Alternative forms to call this method are:
			%  DTRAN.EXISTSTAG(TAG) throws error if TAG does NOT exist for DTRAN.
			%   Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%  Element.EXISTSTAG(DTRAN, TAG) throws error if TAG does NOT exist for DTRAN.
			%   Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%  Element.EXISTSTAG(NNDatasetProcess, TAG) throws error if TAG does NOT exist for NNDatasetProcess.
			%   Error id: [BRAPH2:NNDatasetProcess:WrongInput]
			%
			% Note that the Element.EXISTSTAG(DTRAN) and Element.EXISTSTAG('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			nndatasetprocess_tag_list = cellfun(@(x) NNDatasetProcess.getPropTag(x), num2cell(NNDatasetProcess.getProps()), 'UniformOutput', false);
			check = any(strcmp(tag, nndatasetprocess_tag_list));
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNDatasetProcess:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNDatasetProcess:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tag ' is not a valid tag for NNDatasetProcess.'] ...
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
			%  PROPERTY = DTRAN.GETPROPPROP(POINTER) returns property number of POINTER of DTRAN.
			%  PROPERTY = Element.GETPROPPROP(NNDatasetProcess, POINTER) returns property number of POINTER of NNDatasetProcess.
			%  PROPERTY = DTRAN.GETPROPPROP(NNDatasetProcess, POINTER) returns property number of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPPROP(DTRAN) and Element.GETPROPPROP('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getPropFormat, getPropTag, getPropCategory, getPropDescription,
			%  getPropSettings, getPropDefault, checkProp.
			
			if ischar(pointer)
				nndatasetprocess_tag_list = cellfun(@(x) NNDatasetProcess.getPropTag(x), num2cell(NNDatasetProcess.getProps()), 'UniformOutput', false);
				prop = find(strcmp(pointer, nndatasetprocess_tag_list)); % tag = pointer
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
			%  TAG = DTRAN.GETPROPTAG(POINTER) returns tag of POINTER of DTRAN.
			%  TAG = Element.GETPROPTAG(NNDatasetProcess, POINTER) returns tag of POINTER of NNDatasetProcess.
			%  TAG = DTRAN.GETPROPTAG(NNDatasetProcess, POINTER) returns tag of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPTAG(DTRAN) and Element.GETPROPTAG('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropSettings, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			if ischar(pointer)
				tag = pointer;
			else % numeric
				prop = pointer;
				
				switch prop
					case NNDatasetProcess.D
						tag = NNDatasetProcess.D_TAG;
					otherwise
						tag = getPropTag@ConcreteElement(prop);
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
			%  CATEGORY = DTRAN.GETPROPCATEGORY(POINTER) returns category of POINTER of DTRAN.
			%  CATEGORY = Element.GETPROPCATEGORY(NNDatasetProcess, POINTER) returns category of POINTER of NNDatasetProcess.
			%  CATEGORY = DTRAN.GETPROPCATEGORY(NNDatasetProcess, POINTER) returns category of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPCATEGORY(DTRAN) and Element.GETPROPCATEGORY('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also Category, getPropProp, getPropTag, getPropSettings,
			%  getPropFormat, getPropDescription, getPropDefault, checkProp.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess.D
					prop_category = NNDatasetProcess.D_CATEGORY;
				otherwise
					prop_category = getPropCategory@ConcreteElement(prop);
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
			%  FORMAT = DTRAN.GETPROPFORMAT(POINTER) returns format of POINTER of DTRAN.
			%  FORMAT = Element.GETPROPFORMAT(NNDatasetProcess, POINTER) returns format of POINTER of NNDatasetProcess.
			%  FORMAT = DTRAN.GETPROPFORMAT(NNDatasetProcess, POINTER) returns format of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPFORMAT(DTRAN) and Element.GETPROPFORMAT('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropCategory,
			%  getPropDescription, getPropSettings, getPropDefault, checkProp.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess.D
					prop_format = NNDatasetProcess.D_FORMAT;
				otherwise
					prop_format = getPropFormat@ConcreteElement(prop);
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
			%  DESCRIPTION = DTRAN.GETPROPDESCRIPTION(POINTER) returns description of POINTER of DTRAN.
			%  DESCRIPTION = Element.GETPROPDESCRIPTION(NNDatasetProcess, POINTER) returns description of POINTER of NNDatasetProcess.
			%  DESCRIPTION = DTRAN.GETPROPDESCRIPTION(NNDatasetProcess, POINTER) returns description of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPDESCRIPTION(DTRAN) and Element.GETPROPDESCRIPTION('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory,
			%  getPropFormat, getPropSettings, getPropDefault, checkProp.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess.D
					prop_description = 'D (result, item) processes the datapoints using preprocessing steps (e.g., normalization or standariaztion) and constructs a neural network dataset item for training a neural network model.';
				case NNDatasetProcess.ELCLASS
					prop_description = 'ELCLASS (constant, string) is the class of processing data for a neural networks datasets.';
				case NNDatasetProcess.NAME
					prop_description = 'NAME (constant, string) is the name of processing data for a neural networks datasets.';
				case NNDatasetProcess.DESCRIPTION
					prop_description = 'DESCRIPTION (constant, string) is the description of processing data for a neural networks datasets.';
				case NNDatasetProcess.TEMPLATE
					prop_description = 'TEMPLATE (parameter, item) is the template of processing data for a neural networks datasets.';
				case NNDatasetProcess.ID
					prop_description = 'ID (data, string) is a few-letter code of processing data for a neural networks datasets.';
				case NNDatasetProcess.LABEL
					prop_description = 'LABEL (metadata, string) is an extended label of processing data for a neural networks datasets.';
				case NNDatasetProcess.NOTES
					prop_description = 'NOTES (metadata, string) are some specific notes of processing data for a neural networks datasets.';
				otherwise
					prop_description = getPropDescription@ConcreteElement(prop);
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
			%  SETTINGS = DTRAN.GETPROPSETTINGS(POINTER) returns settings of POINTER of DTRAN.
			%  SETTINGS = Element.GETPROPSETTINGS(NNDatasetProcess, POINTER) returns settings of POINTER of NNDatasetProcess.
			%  SETTINGS = DTRAN.GETPROPSETTINGS(NNDatasetProcess, POINTER) returns settings of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPSETTINGS(DTRAN) and Element.GETPROPSETTINGS('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess.D
					prop_settings = 'NNDataset';
				case NNDatasetProcess.TEMPLATE
					prop_settings = 'NNDatasetProcess';
				otherwise
					prop_settings = getPropSettings@ConcreteElement(prop);
			end
		end
		function prop_default = getPropDefault(pointer)
			%GETPROPDEFAULT returns the default value of a property.
			%
			% DEFAULT = NNDatasetProcess.GETPROPDEFAULT(PROP) returns the default 
			%  value of the property PROP.
			%
			% DEFAULT = NNDatasetProcess.GETPROPDEFAULT(TAG) returns the default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = DTRAN.GETPROPDEFAULT(POINTER) returns the default value of POINTER of DTRAN.
			%  DEFAULT = Element.GETPROPDEFAULT(NNDatasetProcess, POINTER) returns the default value of POINTER of NNDatasetProcess.
			%  DEFAULT = DTRAN.GETPROPDEFAULT(NNDatasetProcess, POINTER) returns the default value of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPDEFAULT(DTRAN) and Element.GETPROPDEFAULT('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also getPropDefaultConditioned, getPropProp, getPropTag, getPropSettings, 
			%  getPropCategory, getPropFormat, getPropDescription, checkProp.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess.D
					prop_default = Format.getFormatDefault(Format.ITEM, NNDatasetProcess.getPropSettings(prop));
				case NNDatasetProcess.ELCLASS
					prop_default = 'NNDatasetProcess';
				case NNDatasetProcess.NAME
					prop_default = 'Processing for a Neural Network Dataset';
				case NNDatasetProcess.DESCRIPTION
					prop_default = 'The processing for a neural network dataset (NNDatasetProcess) processes the raw data into a neural network dataset. The resulting neural network dataset contains all the datapoints from the raw data, along with its corresponding labels. Instances of this class should not be created. Use one of its subclasses instead.';
				case NNDatasetProcess.TEMPLATE
					prop_default = Format.getFormatDefault(Format.ITEM, NNDatasetProcess.getPropSettings(prop));
				case NNDatasetProcess.ID
					prop_default = 'NNDatasetProcess ID';
				case NNDatasetProcess.LABEL
					prop_default = 'NNDatasetProcess label';
				case NNDatasetProcess.NOTES
					prop_default = 'NNDatasetProcess notes';
				otherwise
					prop_default = getPropDefault@ConcreteElement(prop);
			end
		end
		function prop_default = getPropDefaultConditioned(pointer)
			%GETPROPDEFAULTCONDITIONED returns the conditioned default value of a property.
			%
			% DEFAULT = NNDatasetProcess.GETPROPDEFAULTCONDITIONED(PROP) returns the conditioned default 
			%  value of the property PROP.
			%
			% DEFAULT = NNDatasetProcess.GETPROPDEFAULTCONDITIONED(TAG) returns the conditioned default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = DTRAN.GETPROPDEFAULTCONDITIONED(POINTER) returns the conditioned default value of POINTER of DTRAN.
			%  DEFAULT = Element.GETPROPDEFAULTCONDITIONED(NNDatasetProcess, POINTER) returns the conditioned default value of POINTER of NNDatasetProcess.
			%  DEFAULT = DTRAN.GETPROPDEFAULTCONDITIONED(NNDatasetProcess, POINTER) returns the conditioned default value of POINTER of NNDatasetProcess.
			%
			% Note that the Element.GETPROPDEFAULTCONDITIONED(DTRAN) and Element.GETPROPDEFAULTCONDITIONED('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also conditioning, getPropDefault, getPropProp, getPropTag, 
			%  getPropSettings, getPropCategory, getPropFormat, getPropDescription, 
			%  checkProp.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			prop_default = NNDatasetProcess.conditioning(prop, NNDatasetProcess.getPropDefault(prop));
		end
	end
	methods (Static) % checkProp
		function prop_check = checkProp(pointer, value)
			%CHECKPROP checks whether a value has the correct format/error.
			%
			% CHECK = DTRAN.CHECKPROP(POINTER, VALUE) checks whether
			%  VALUE is an acceptable value for the format of the property
			%  POINTER (POINTER = PROP or TAG).
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  CHECK = DTRAN.CHECKPROP(POINTER, VALUE) checks VALUE format for PROP of DTRAN.
			%  CHECK = Element.CHECKPROP(NNDatasetProcess, PROP, VALUE) checks VALUE format for PROP of NNDatasetProcess.
			%  CHECK = DTRAN.CHECKPROP(NNDatasetProcess, PROP, VALUE) checks VALUE format for PROP of NNDatasetProcess.
			% 
			% DTRAN.CHECKPROP(POINTER, VALUE) throws an error if VALUE is
			%  NOT an acceptable value for the format of the property POINTER.
			%  Error id: €BRAPH2.STR€:NNDatasetProcess:€BRAPH2.WRONG_INPUT€
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DTRAN.CHECKPROP(POINTER, VALUE) throws error if VALUE has not a valid format for PROP of DTRAN.
			%   Error id: €BRAPH2.STR€:NNDatasetProcess:€BRAPH2.WRONG_INPUT€
			%  Element.CHECKPROP(NNDatasetProcess, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNDatasetProcess.
			%   Error id: €BRAPH2.STR€:NNDatasetProcess:€BRAPH2.WRONG_INPUT€
			%  DTRAN.CHECKPROP(NNDatasetProcess, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNDatasetProcess.
			%   Error id: €BRAPH2.STR€:NNDatasetProcess:€BRAPH2.WRONG_INPUT€]
			% 
			% Note that the Element.CHECKPROP(DTRAN) and Element.CHECKPROP('NNDatasetProcess')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropSettings,
			% getPropCategory, getPropFormat, getPropDescription, getPropDefault.
			
			prop = NNDatasetProcess.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess.D % __NNDatasetProcess.D__
					check = Format.checkFormat(Format.ITEM, value, NNDatasetProcess.getPropSettings(prop));
				case NNDatasetProcess.TEMPLATE % __NNDatasetProcess.TEMPLATE__
					check = Format.checkFormat(Format.ITEM, value, NNDatasetProcess.getPropSettings(prop));
				otherwise
					if prop <= ConcreteElement.getPropNumber()
						check = checkProp@ConcreteElement(prop, value);
					end
			end
			
			if nargout == 1
				prop_check = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNDatasetProcess:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNDatasetProcess:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(value, 100, ' ...') ' is not a valid property ' NNDatasetProcess.getPropTag(prop) ' (' NNDatasetProcess.getFormatTag(NNDatasetProcess.getPropFormat(prop)) ').'] ...
					)
			end
		end
	end
	methods (Access=protected) % calculate value
		function value = calculateValue(dtran, prop, varargin)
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
				case NNDatasetProcess.D % __NNDatasetProcess.D__
					rng_settings_ = rng(); rng(dtran.getPropSeed(NNDatasetProcess.D), 'twister')
					
					value = NNDataset();
					
					rng(rng_settings_)
					
				otherwise
					if prop <= ConcreteElement.getPropNumber()
						value = calculateValue@ConcreteElement(dtran, prop, varargin{:});
					else
						value = calculateValue@Element(dtran, prop, varargin{:});
					end
			end
			
		end
	end
end
