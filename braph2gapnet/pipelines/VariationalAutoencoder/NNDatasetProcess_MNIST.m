classdef NNDatasetProcess_MNIST < NNDatasetProcess
	%NNDatasetProcess_MNIST processes raw MNIST data into a neural network datasets.
	% It is a subclass of <a href="matlab:help NNDatasetProcess">NNDatasetProcess</a>.
	%
	% The MNIST processing for a neural network dataset (NNDatasetProcess_MNIST) processes the raw MNIST data into a neural network dataset. 
	%  The resulting neural network dataset contains all the datapoints from the raw data, along with its corresponding labels.
	%
	% NNDatasetProcess_MNIST methods (constructor):
	%  NNDatasetProcess_MNIST - constructor
	%
	% NNDatasetProcess_MNIST methods:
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
	% NNDatasetProcess_MNIST methods (display):
	%  tostring - string with information about the processing for a neural network data
	%  disp - displays information about the processing for a neural network data
	%  tree - displays the tree of the processing for a neural network data
	%
	% NNDatasetProcess_MNIST methods (miscellanea):
	%  getNoValue - returns a pointer to a persistent instance of NoValue
	%               Use it as Element.getNoValue()
	%  getCallback - returns the callback to a property
	%  isequal - determines whether two processing for a neural network data are equal (values, locked)
	%  getElementList - returns a list with all subelements
	%  copy - copies the processing for a neural network data
	%
	% NNDatasetProcess_MNIST methods (save/load, Static):
	%  save - saves BRAPH2 processing for a neural network data as b2 file
	%  load - loads a BRAPH2 processing for a neural network data from a b2 file
	%
	% NNDatasetProcess_MNIST method (JSON encode):
	%  encodeJSON - returns a JSON string encoding the processing for a neural network data
	%
	% NNDatasetProcess_MNIST method (JSON decode, Static):
	%   decodeJSON - returns a JSON string encoding the processing for a neural network data
	%
	% NNDatasetProcess_MNIST methods (inspection, Static):
	%  getClass - returns the class of the processing for a neural network data
	%  getSubclasses - returns all subclasses of NNDatasetProcess_MNIST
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
	% NNDatasetProcess_MNIST methods (GUI):
	%  getPanelProp - returns a prop panel
	%
	% NNDatasetProcess_MNIST methods (GUI, Static):
	%  getGUIMenuImport - returns the importer menu
	%  getGUIMenuExport - returns the exporter menu
	%
	% NNDatasetProcess_MNIST methods (category, Static):
	%  getCategories - returns the list of categories
	%  getCategoryNumber - returns the number of categories
	%  existsCategory - returns whether a category exists/error
	%  getCategoryTag - returns the tag of a category
	%  getCategoryName - returns the name of a category
	%  getCategoryDescription - returns the description of a category
	%
	% NNDatasetProcess_MNIST methods (format, Static):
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
	% To print full list of constants, click here <a href="matlab:metaclass = ?NNDatasetProcess_MNIST; properties = metaclass.PropertyList;for i = 1:1:length(properties), if properties(i).Constant, disp([properties(i).Name newline() tostring(properties(i).DefaultValue) newline()]), end, end">NNDatasetProcess_MNIST constants</a>.
	%
	%
	% See also NNDatasetProcess, NNDataPoint.
	%
	% BUILD BRAPH2 BRAPH2.BUILD class_name 1
	
	properties (Constant) % properties
		MNIST_IMAGE_FILE = NNDatasetProcess.getPropNumber() + 1;
		MNIST_IMAGE_FILE_TAG = 'MNIST_IMAGE_FILE';
		MNIST_IMAGE_FILE_CATEGORY = Category.DATA;
		MNIST_IMAGE_FILE_FORMAT = Format.STRING;
		
		MNIST_LABEL_FILE = NNDatasetProcess.getPropNumber() + 2;
		MNIST_LABEL_FILE_TAG = 'MNIST_LABEL_FILE';
		MNIST_LABEL_FILE_CATEGORY = Category.DATA;
		MNIST_LABEL_FILE_FORMAT = Format.STRING;
		
		EXTRACT_IMAGES = NNDatasetProcess.getPropNumber() + 3;
		EXTRACT_IMAGES_TAG = 'EXTRACT_IMAGES';
		EXTRACT_IMAGES_CATEGORY = Category.QUERY;
		EXTRACT_IMAGES_FORMAT = Format.CELL;
		
		EXTRACT_LABELS = NNDatasetProcess.getPropNumber() + 4;
		EXTRACT_LABELS_TAG = 'EXTRACT_LABELS';
		EXTRACT_LABELS_CATEGORY = Category.QUERY;
		EXTRACT_LABELS_FORMAT = Format.STRINGLIST;
	end
	methods % constructor
		function dproc = NNDatasetProcess_MNIST(varargin)
			%NNDatasetProcess_MNIST() creates a processing for a neural network data.
			%
			% NNDatasetProcess_MNIST(PROP, VALUE, ...) with property PROP initialized to VALUE.
			%
			% NNDatasetProcess_MNIST(TAG, VALUE, ...) with property TAG set to VALUE.
			%
			% Multiple properties can be initialized at once identifying
			%  them with either property numbers (PROP) or tags (TAG).
			%
			%
			% See also Category, Format.
			
			dproc = dproc@NNDatasetProcess(varargin{:});
		end
	end
	methods (Static) % inspection
		function build = getBuild()
			%GETBUILD returns the build of the processing for a neural network data.
			%
			% BUILD = NNDatasetProcess_MNIST.GETBUILD() returns the build of 'NNDatasetProcess_MNIST'.
			%
			% Alternative forms to call this method are:
			%  BUILD = DPROC.GETBUILD() returns the build of the processing for a neural network data DPROC.
			%  BUILD = Element.GETBUILD(DPROC) returns the build of 'DPROC'.
			%  BUILD = Element.GETBUILD('NNDatasetProcess_MNIST') returns the build of 'NNDatasetProcess_MNIST'.
			%
			% Note that the Element.GETBUILD(DPROC) and Element.GETBUILD('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			
			build = 1;
		end
		function dproc_class = getClass()
			%GETCLASS returns the class of the processing for a neural network data.
			%
			% CLASS = NNDatasetProcess_MNIST.GETCLASS() returns the class 'NNDatasetProcess_MNIST'.
			%
			% Alternative forms to call this method are:
			%  CLASS = DPROC.GETCLASS() returns the class of the processing for a neural network data DPROC.
			%  CLASS = Element.GETCLASS(DPROC) returns the class of 'DPROC'.
			%  CLASS = Element.GETCLASS('NNDatasetProcess_MNIST') returns 'NNDatasetProcess_MNIST'.
			%
			% Note that the Element.GETCLASS(DPROC) and Element.GETCLASS('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			
			dproc_class = 'NNDatasetProcess_MNIST';
		end
		function subclass_list = getSubclasses()
			%GETSUBCLASSES returns all subclasses of the processing for a neural network data.
			%
			% LIST = NNDatasetProcess_MNIST.GETSUBCLASSES() returns all subclasses of 'NNDatasetProcess_MNIST'.
			%
			% Alternative forms to call this method are:
			%  LIST = DPROC.GETSUBCLASSES() returns all subclasses of the processing for a neural network data DPROC.
			%  LIST = Element.GETSUBCLASSES(DPROC) returns all subclasses of 'DPROC'.
			%  LIST = Element.GETSUBCLASSES('NNDatasetProcess_MNIST') returns all subclasses of 'NNDatasetProcess_MNIST'.
			%
			% Note that the Element.GETSUBCLASSES(DPROC) and Element.GETSUBCLASSES('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also subclasses.
			
			subclass_list = subclasses('NNDatasetProcess_MNIST', [], [], true);
		end
		function prop_list = getProps(category)
			%GETPROPS returns the property list of processing for a neural network data.
			%
			% PROPS = NNDatasetProcess_MNIST.GETPROPS() returns the property list of processing for a neural network data
			%  as a row vector.
			%
			% PROPS = NNDatasetProcess_MNIST.GETPROPS(CATEGORY) returns the property list 
			%  of category CATEGORY.
			%
			% Alternative forms to call this method are:
			%  PROPS = DPROC.GETPROPS([CATEGORY]) returns the property list of the processing for a neural network data DPROC.
			%  PROPS = Element.GETPROPS(DPROC[, CATEGORY]) returns the property list of 'DPROC'.
			%  PROPS = Element.GETPROPS('NNDatasetProcess_MNIST'[, CATEGORY]) returns the property list of 'NNDatasetProcess_MNIST'.
			%
			% Note that the Element.GETPROPS(DPROC) and Element.GETPROPS('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getPropNumber, Category.
			
			if nargin == 0
				prop_list = [ ...
					NNDatasetProcess.getProps() ...
						NNDatasetProcess_MNIST.MNIST_IMAGE_FILE ...
						NNDatasetProcess_MNIST.MNIST_LABEL_FILE ...
						NNDatasetProcess_MNIST.EXTRACT_IMAGES ...
						NNDatasetProcess_MNIST.EXTRACT_LABELS ...
						];
				return
			end
			
			switch category
				case Category.CONSTANT
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.CONSTANT) ...
						];
				case Category.METADATA
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.METADATA) ...
						];
				case Category.PARAMETER
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.PARAMETER) ...
						];
				case Category.DATA
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.DATA) ...
						NNDatasetProcess_MNIST.MNIST_IMAGE_FILE ...
						NNDatasetProcess_MNIST.MNIST_LABEL_FILE ...
						];
				case Category.RESULT
					prop_list = [
						NNDatasetProcess.getProps(Category.RESULT) ...
						];
				case Category.QUERY
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.QUERY) ...
						NNDatasetProcess_MNIST.EXTRACT_IMAGES ...
						NNDatasetProcess_MNIST.EXTRACT_LABELS ...
						];
				case Category.EVANESCENT
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.EVANESCENT) ...
						];
				case Category.FIGURE
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.FIGURE) ...
						];
				case Category.GUI
					prop_list = [ ...
						NNDatasetProcess.getProps(Category.GUI) ...
						];
			end
		end
		function prop_number = getPropNumber(varargin)
			%GETPROPNUMBER returns the property number of processing for a neural network data.
			%
			% N = NNDatasetProcess_MNIST.GETPROPNUMBER() returns the property number of processing for a neural network data.
			%
			% N = NNDatasetProcess_MNIST.GETPROPNUMBER(CATEGORY) returns the property number of processing for a neural network data
			%  of category CATEGORY
			%
			% Alternative forms to call this method are:
			%  N = DPROC.GETPROPNUMBER([CATEGORY]) returns the property number of the processing for a neural network data DPROC.
			%  N = Element.GETPROPNUMBER(DPROC) returns the property number of 'DPROC'.
			%  N = Element.GETPROPNUMBER('NNDatasetProcess_MNIST') returns the property number of 'NNDatasetProcess_MNIST'.
			%
			% Note that the Element.GETPROPNUMBER(DPROC) and Element.GETPROPNUMBER('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getProps, Category.
			
			prop_number = numel(NNDatasetProcess_MNIST.getProps(varargin{:}));
		end
		function check_out = existsProp(prop)
			%EXISTSPROP checks whether property exists in processing for a neural network data/error.
			%
			% CHECK = NNDatasetProcess_MNIST.EXISTSPROP(PROP) checks whether the property PROP exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = DPROC.EXISTSPROP(PROP) checks whether PROP exists for DPROC.
			%  CHECK = Element.EXISTSPROP(DPROC, PROP) checks whether PROP exists for DPROC.
			%  CHECK = Element.EXISTSPROP(NNDatasetProcess_MNIST, PROP) checks whether PROP exists for NNDatasetProcess_MNIST.
			%
			% Element.EXISTSPROP(PROP) throws an error if the PROP does NOT exist.
			%  Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%
			% Alternative forms to call this method are:
			%  DPROC.EXISTSPROP(PROP) throws error if PROP does NOT exist for DPROC.
			%   Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%  Element.EXISTSPROP(DPROC, PROP) throws error if PROP does NOT exist for DPROC.
			%   Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%  Element.EXISTSPROP(NNDatasetProcess_MNIST, PROP) throws error if PROP does NOT exist for NNDatasetProcess_MNIST.
			%   Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%
			% Note that the Element.EXISTSPROP(DPROC) and Element.EXISTSPROP('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			check = any(prop == NNDatasetProcess_MNIST.getProps());
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNDatasetProcess_MNIST:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNDatasetProcess_MNIST:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(prop, 100, ' ...') ' is not a valid prop for NNDatasetProcess_MNIST.'] ...
					)
			end
		end
		function check_out = existsTag(tag)
			%EXISTSTAG checks whether tag exists in processing for a neural network data/error.
			%
			% CHECK = NNDatasetProcess_MNIST.EXISTSTAG(TAG) checks whether a property with tag TAG exists.
			%
			% Alternative forms to call this method are:
			%  CHECK = DPROC.EXISTSTAG(TAG) checks whether TAG exists for DPROC.
			%  CHECK = Element.EXISTSTAG(DPROC, TAG) checks whether TAG exists for DPROC.
			%  CHECK = Element.EXISTSTAG(NNDatasetProcess_MNIST, TAG) checks whether TAG exists for NNDatasetProcess_MNIST.
			%
			% Element.EXISTSTAG(TAG) throws an error if the TAG does NOT exist.
			%  Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%
			% Alternative forms to call this method are:
			%  DPROC.EXISTSTAG(TAG) throws error if TAG does NOT exist for DPROC.
			%   Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%  Element.EXISTSTAG(DPROC, TAG) throws error if TAG does NOT exist for DPROC.
			%   Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%  Element.EXISTSTAG(NNDatasetProcess_MNIST, TAG) throws error if TAG does NOT exist for NNDatasetProcess_MNIST.
			%   Error id: [BRAPH2:NNDatasetProcess_MNIST:WrongInput]
			%
			% Note that the Element.EXISTSTAG(DPROC) and Element.EXISTSTAG('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getProps, existsTag.
			
			nndatasetprocess_mnist_tag_list = cellfun(@(x) NNDatasetProcess_MNIST.getPropTag(x), num2cell(NNDatasetProcess_MNIST.getProps()), 'UniformOutput', false);
			check = any(strcmp(tag, nndatasetprocess_mnist_tag_list));
			
			if nargout == 1
				check_out = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNDatasetProcess_MNIST:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNDatasetProcess_MNIST:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tag ' is not a valid tag for NNDatasetProcess_MNIST.'] ...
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
			%  PROPERTY = DPROC.GETPROPPROP(POINTER) returns property number of POINTER of DPROC.
			%  PROPERTY = Element.GETPROPPROP(NNDatasetProcess_MNIST, POINTER) returns property number of POINTER of NNDatasetProcess_MNIST.
			%  PROPERTY = DPROC.GETPROPPROP(NNDatasetProcess_MNIST, POINTER) returns property number of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPPROP(DPROC) and Element.GETPROPPROP('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getPropFormat, getPropTag, getPropCategory, getPropDescription,
			%  getPropSettings, getPropDefault, checkProp.
			
			if ischar(pointer)
				nndatasetprocess_mnist_tag_list = cellfun(@(x) NNDatasetProcess_MNIST.getPropTag(x), num2cell(NNDatasetProcess_MNIST.getProps()), 'UniformOutput', false);
				prop = find(strcmp(pointer, nndatasetprocess_mnist_tag_list)); % tag = pointer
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
			%  TAG = DPROC.GETPROPTAG(POINTER) returns tag of POINTER of DPROC.
			%  TAG = Element.GETPROPTAG(NNDatasetProcess_MNIST, POINTER) returns tag of POINTER of NNDatasetProcess_MNIST.
			%  TAG = DPROC.GETPROPTAG(NNDatasetProcess_MNIST, POINTER) returns tag of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPTAG(DPROC) and Element.GETPROPTAG('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropSettings, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			if ischar(pointer)
				tag = pointer;
			else % numeric
				prop = pointer;
				
				switch prop
					case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE
						tag = NNDatasetProcess_MNIST.MNIST_IMAGE_FILE_TAG;
					case NNDatasetProcess_MNIST.MNIST_LABEL_FILE
						tag = NNDatasetProcess_MNIST.MNIST_LABEL_FILE_TAG;
					case NNDatasetProcess_MNIST.EXTRACT_IMAGES
						tag = NNDatasetProcess_MNIST.EXTRACT_IMAGES_TAG;
					case NNDatasetProcess_MNIST.EXTRACT_LABELS
						tag = NNDatasetProcess_MNIST.EXTRACT_LABELS_TAG;
					otherwise
						tag = getPropTag@NNDatasetProcess(prop);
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
			%  CATEGORY = DPROC.GETPROPCATEGORY(POINTER) returns category of POINTER of DPROC.
			%  CATEGORY = Element.GETPROPCATEGORY(NNDatasetProcess_MNIST, POINTER) returns category of POINTER of NNDatasetProcess_MNIST.
			%  CATEGORY = DPROC.GETPROPCATEGORY(NNDatasetProcess_MNIST, POINTER) returns category of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPCATEGORY(DPROC) and Element.GETPROPCATEGORY('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also Category, getPropProp, getPropTag, getPropSettings,
			%  getPropFormat, getPropDescription, getPropDefault, checkProp.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE
					prop_category = NNDatasetProcess_MNIST.MNIST_IMAGE_FILE_CATEGORY;
				case NNDatasetProcess_MNIST.MNIST_LABEL_FILE
					prop_category = NNDatasetProcess_MNIST.MNIST_LABEL_FILE_CATEGORY;
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES
					prop_category = NNDatasetProcess_MNIST.EXTRACT_IMAGES_CATEGORY;
				case NNDatasetProcess_MNIST.EXTRACT_LABELS
					prop_category = NNDatasetProcess_MNIST.EXTRACT_LABELS_CATEGORY;
				otherwise
					prop_category = getPropCategory@NNDatasetProcess(prop);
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
			%  FORMAT = DPROC.GETPROPFORMAT(POINTER) returns format of POINTER of DPROC.
			%  FORMAT = Element.GETPROPFORMAT(NNDatasetProcess_MNIST, POINTER) returns format of POINTER of NNDatasetProcess_MNIST.
			%  FORMAT = DPROC.GETPROPFORMAT(NNDatasetProcess_MNIST, POINTER) returns format of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPFORMAT(DPROC) and Element.GETPROPFORMAT('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropCategory,
			%  getPropDescription, getPropSettings, getPropDefault, checkProp.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE
					prop_format = NNDatasetProcess_MNIST.MNIST_IMAGE_FILE_FORMAT;
				case NNDatasetProcess_MNIST.MNIST_LABEL_FILE
					prop_format = NNDatasetProcess_MNIST.MNIST_LABEL_FILE_FORMAT;
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES
					prop_format = NNDatasetProcess_MNIST.EXTRACT_IMAGES_FORMAT;
				case NNDatasetProcess_MNIST.EXTRACT_LABELS
					prop_format = NNDatasetProcess_MNIST.EXTRACT_LABELS_FORMAT;
				otherwise
					prop_format = getPropFormat@NNDatasetProcess(prop);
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
			%  DESCRIPTION = DPROC.GETPROPDESCRIPTION(POINTER) returns description of POINTER of DPROC.
			%  DESCRIPTION = Element.GETPROPDESCRIPTION(NNDatasetProcess_MNIST, POINTER) returns description of POINTER of NNDatasetProcess_MNIST.
			%  DESCRIPTION = DPROC.GETPROPDESCRIPTION(NNDatasetProcess_MNIST, POINTER) returns description of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPDESCRIPTION(DPROC) and Element.GETPROPDESCRIPTION('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory,
			%  getPropFormat, getPropSettings, getPropDefault, checkProp.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE
					prop_description = 'MNIST_IMAGE_FILE (data, string) contains the file directory of the MNIST data.';
				case NNDatasetProcess_MNIST.MNIST_LABEL_FILE
					prop_description = 'MNIST_LABEL_FILE (data, string) contains the file directory of the MNIST labels.';
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES
					prop_description = 'EXTRACT_IMAGES (query, cell) extracts the images from the specified IDX files.';
				case NNDatasetProcess_MNIST.EXTRACT_LABELS
					prop_description = 'EXTRACT_LABELS (query, stringlist) extracts the labels from the specified IDX files.';
				case NNDatasetProcess_MNIST.ELCLASS
					prop_description = 'ELCLASS (constant, string) is the class of processing MNIST data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.NAME
					prop_description = 'NAME (constant, string) is the name of processing MNIST data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.DESCRIPTION
					prop_description = 'DESCRIPTION (constant, string) is the description of processing data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.TEMPLATE
					prop_description = 'TEMPLATE (parameter, item) is the template of processing data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.ID
					prop_description = 'ID (data, string) is a few-letter code of processing data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.LABEL
					prop_description = 'LABEL (metadata, string) is an extended label of processing data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.NOTES
					prop_description = 'NOTES (metadata, string) are some specific notes of processing data for a neural networks datasets.';
				case NNDatasetProcess_MNIST.D
					prop_description = 'D (result, item) is the neural network dataset containing the datapoint processed from the raw data.';
				otherwise
					prop_description = getPropDescription@NNDatasetProcess(prop);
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
			%  SETTINGS = DPROC.GETPROPSETTINGS(POINTER) returns settings of POINTER of DPROC.
			%  SETTINGS = Element.GETPROPSETTINGS(NNDatasetProcess_MNIST, POINTER) returns settings of POINTER of NNDatasetProcess_MNIST.
			%  SETTINGS = DPROC.GETPROPSETTINGS(NNDatasetProcess_MNIST, POINTER) returns settings of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPSETTINGS(DPROC) and Element.GETPROPSETTINGS('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getPropProp, getPropTag, getPropCategory, getPropFormat,
			%  getPropDescription, getPropDefault, checkProp.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE
					prop_settings = Format.getFormatSettings(Format.STRING);
				case NNDatasetProcess_MNIST.MNIST_LABEL_FILE
					prop_settings = Format.getFormatSettings(Format.STRING);
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES
					prop_settings = Format.getFormatSettings(Format.CELL);
				case NNDatasetProcess_MNIST.EXTRACT_LABELS
					prop_settings = Format.getFormatSettings(Format.STRINGLIST);
				case NNDatasetProcess_MNIST.TEMPLATE
					prop_settings = 'NNDatasetProcess_MNIST';
				case NNDatasetProcess_MNIST.D
					prop_settings = 'NNDataset';
				otherwise
					prop_settings = getPropSettings@NNDatasetProcess(prop);
			end
		end
		function prop_default = getPropDefault(pointer)
			%GETPROPDEFAULT returns the default value of a property.
			%
			% DEFAULT = NNDatasetProcess_MNIST.GETPROPDEFAULT(PROP) returns the default 
			%  value of the property PROP.
			%
			% DEFAULT = NNDatasetProcess_MNIST.GETPROPDEFAULT(TAG) returns the default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = DPROC.GETPROPDEFAULT(POINTER) returns the default value of POINTER of DPROC.
			%  DEFAULT = Element.GETPROPDEFAULT(NNDatasetProcess_MNIST, POINTER) returns the default value of POINTER of NNDatasetProcess_MNIST.
			%  DEFAULT = DPROC.GETPROPDEFAULT(NNDatasetProcess_MNIST, POINTER) returns the default value of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPDEFAULT(DPROC) and Element.GETPROPDEFAULT('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also getPropDefaultConditioned, getPropProp, getPropTag, getPropSettings, 
			%  getPropCategory, getPropFormat, getPropDescription, checkProp.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE
					prop_default = Format.getFormatDefault(Format.STRING, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.MNIST_LABEL_FILE
					prop_default = Format.getFormatDefault(Format.STRING, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES
					prop_default = Format.getFormatDefault(Format.CELL, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.EXTRACT_LABELS
					prop_default = Format.getFormatDefault(Format.STRINGLIST, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.ELCLASS
					prop_default = 'NNDatasetProcess_MNIST';
				case NNDatasetProcess_MNIST.NAME
					prop_default = 'Processing MNIST for a Neural Network Dataset';
				case NNDatasetProcess_MNIST.DESCRIPTION
					prop_default = 'The MNIST processing for a neural network dataset (NNDatasetProcess_MNIST) processes the raw MNIST data into a neural network dataset. The resulting neural network dataset contains all the datapoints from the raw data, along with its corresponding labels.';
				case NNDatasetProcess_MNIST.TEMPLATE
					prop_default = Format.getFormatDefault(Format.ITEM, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.ID
					prop_default = 'NNDatasetProcess_MNIST ID';
				case NNDatasetProcess_MNIST.LABEL
					prop_default = 'NNDatasetProcess_MNIST label';
				case NNDatasetProcess_MNIST.NOTES
					prop_default = 'NNDatasetProcess_MNIST notes';
				case NNDatasetProcess_MNIST.D
					prop_default = Format.getFormatDefault(Format.ITEM, NNDatasetProcess_MNIST.getPropSettings(prop));
				otherwise
					prop_default = getPropDefault@NNDatasetProcess(prop);
			end
		end
		function prop_default = getPropDefaultConditioned(pointer)
			%GETPROPDEFAULTCONDITIONED returns the conditioned default value of a property.
			%
			% DEFAULT = NNDatasetProcess_MNIST.GETPROPDEFAULTCONDITIONED(PROP) returns the conditioned default 
			%  value of the property PROP.
			%
			% DEFAULT = NNDatasetProcess_MNIST.GETPROPDEFAULTCONDITIONED(TAG) returns the conditioned default 
			%  value of the property with tag TAG.
			%
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DEFAULT = DPROC.GETPROPDEFAULTCONDITIONED(POINTER) returns the conditioned default value of POINTER of DPROC.
			%  DEFAULT = Element.GETPROPDEFAULTCONDITIONED(NNDatasetProcess_MNIST, POINTER) returns the conditioned default value of POINTER of NNDatasetProcess_MNIST.
			%  DEFAULT = DPROC.GETPROPDEFAULTCONDITIONED(NNDatasetProcess_MNIST, POINTER) returns the conditioned default value of POINTER of NNDatasetProcess_MNIST.
			%
			% Note that the Element.GETPROPDEFAULTCONDITIONED(DPROC) and Element.GETPROPDEFAULTCONDITIONED('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also conditioning, getPropDefault, getPropProp, getPropTag, 
			%  getPropSettings, getPropCategory, getPropFormat, getPropDescription, 
			%  checkProp.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			prop_default = NNDatasetProcess_MNIST.conditioning(prop, NNDatasetProcess_MNIST.getPropDefault(prop));
		end
	end
	methods (Static) % checkProp
		function prop_check = checkProp(pointer, value)
			%CHECKPROP checks whether a value has the correct format/error.
			%
			% CHECK = DPROC.CHECKPROP(POINTER, VALUE) checks whether
			%  VALUE is an acceptable value for the format of the property
			%  POINTER (POINTER = PROP or TAG).
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  CHECK = DPROC.CHECKPROP(POINTER, VALUE) checks VALUE format for PROP of DPROC.
			%  CHECK = Element.CHECKPROP(NNDatasetProcess_MNIST, PROP, VALUE) checks VALUE format for PROP of NNDatasetProcess_MNIST.
			%  CHECK = DPROC.CHECKPROP(NNDatasetProcess_MNIST, PROP, VALUE) checks VALUE format for PROP of NNDatasetProcess_MNIST.
			% 
			% DPROC.CHECKPROP(POINTER, VALUE) throws an error if VALUE is
			%  NOT an acceptable value for the format of the property POINTER.
			%  Error id: €BRAPH2.STR€:NNDatasetProcess_MNIST:€BRAPH2.WRONG_INPUT€
			% 
			% Alternative forms to call this method are (POINTER = PROP or TAG):
			%  DPROC.CHECKPROP(POINTER, VALUE) throws error if VALUE has not a valid format for PROP of DPROC.
			%   Error id: €BRAPH2.STR€:NNDatasetProcess_MNIST:€BRAPH2.WRONG_INPUT€
			%  Element.CHECKPROP(NNDatasetProcess_MNIST, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNDatasetProcess_MNIST.
			%   Error id: €BRAPH2.STR€:NNDatasetProcess_MNIST:€BRAPH2.WRONG_INPUT€
			%  DPROC.CHECKPROP(NNDatasetProcess_MNIST, PROP, VALUE) throws error if VALUE has not a valid format for PROP of NNDatasetProcess_MNIST.
			%   Error id: €BRAPH2.STR€:NNDatasetProcess_MNIST:€BRAPH2.WRONG_INPUT€]
			% 
			% Note that the Element.CHECKPROP(DPROC) and Element.CHECKPROP('NNDatasetProcess_MNIST')
			%  are less computationally efficient.
			%
			% See also Format, getPropProp, getPropTag, getPropSettings,
			% getPropCategory, getPropFormat, getPropDescription, getPropDefault.
			
			prop = NNDatasetProcess_MNIST.getPropProp(pointer);
			
			switch prop
				case NNDatasetProcess_MNIST.MNIST_IMAGE_FILE % __NNDatasetProcess_MNIST.MNIST_IMAGE_FILE__
					check = Format.checkFormat(Format.STRING, value, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.MNIST_LABEL_FILE % __NNDatasetProcess_MNIST.MNIST_LABEL_FILE__
					check = Format.checkFormat(Format.STRING, value, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES % __NNDatasetProcess_MNIST.EXTRACT_IMAGES__
					check = Format.checkFormat(Format.CELL, value, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.EXTRACT_LABELS % __NNDatasetProcess_MNIST.EXTRACT_LABELS__
					check = Format.checkFormat(Format.STRINGLIST, value, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.TEMPLATE % __NNDatasetProcess_MNIST.TEMPLATE__
					check = Format.checkFormat(Format.ITEM, value, NNDatasetProcess_MNIST.getPropSettings(prop));
				case NNDatasetProcess_MNIST.D % __NNDatasetProcess_MNIST.D__
					check = Format.checkFormat(Format.ITEM, value, NNDatasetProcess_MNIST.getPropSettings(prop));
				otherwise
					if prop <= NNDatasetProcess.getPropNumber()
						check = checkProp@NNDatasetProcess(prop, value);
					end
			end
			
			if nargout == 1
				prop_check = check;
			elseif ~check
				error( ...
					[BRAPH2.STR ':NNDatasetProcess_MNIST:' BRAPH2.WRONG_INPUT], ...
					[BRAPH2.STR ':NNDatasetProcess_MNIST:' BRAPH2.WRONG_INPUT '\n' ...
					'The value ' tostring(value, 100, ' ...') ' is not a valid property ' NNDatasetProcess_MNIST.getPropTag(prop) ' (' NNDatasetProcess_MNIST.getFormatTag(NNDatasetProcess_MNIST.getPropFormat(prop)) ').'] ...
					)
			end
		end
	end
	methods (Access=protected) % calculate value
		function value = calculateValue(dproc, prop, varargin)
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
				case NNDatasetProcess_MNIST.EXTRACT_IMAGES % __NNDatasetProcess_MNIST.EXTRACT_IMAGES__
					dataFolder = fullfile(tempdir, 'mnist');
					filename = dproc.get('MNIST_IMAGE_FILE');
					if isempty(filename)
					    %fprintf([newline "There is no MNIST image file."])
					    value = {};
					    return
					end
					gunzip(filename, dataFolder)
					
					[~, name, ~] = fileparts(filename);
					
					[fileID, errmsg] = fopen(fullfile(dataFolder, name), 'r', 'b');
					if fileID < 0
					    error(errmsg);
					end
					
					magicNum = fread(fileID, 1, 'int32', 0, 'b');
					if magicNum == 2051
					    fprintf([newline 'Read MNIST image data...'])
					end
					
					numImages = fread(fileID, 1, 'int32', 0, 'b');
					fprintf([newline 'Number of images in the dataset: %6d ...'], numImages);
					numRows = fread(fileID, 1, 'int32', 0, 'b');
					numCols = fread(fileID, 1, 'int32', 0, 'b');
					
					X = fread(fileID, inf, 'unsigned char');
					
					X = reshape(X, numCols, numRows, numImages);
					X = permute(X,[2 1 3]);
					X = X ./ 255;
					X = reshape(X, [28, 28, 1, size(X, 3)]);
					
					fclose(fileID);
					
					for i = 1:size(X, 4)
					    value{i} =  X(:, :, :, i);
					end
					
				case NNDatasetProcess_MNIST.EXTRACT_LABELS % __NNDatasetProcess_MNIST.EXTRACT_LABELS__
					dataFolder = fullfile(tempdir, 'mnist');
					filename = dproc.get('MNIST_LABEL_FILE');
					if isempty(filename)
					    %fprintf([newline "There is no MNIST label file."])
					    value = {};
					    return
					end
					gunzip(filename, dataFolder)
					[~, name, ~] = fileparts(filename);
					
					[fileID, errmsg] = fopen(fullfile(dataFolder, name), 'r', 'b');
					
					if fileID < 0
					    error(errmsg);
					end
					
					magicNum = fread(fileID, 1, 'int32', 0, 'b');
					if magicNum == 2049
					    fprintf([newline 'Read MNIST label data...'])
					end
					
					numItems = fread(fileID, 1, 'int32', 0, 'b');
					fprintf([newline 'Number of labels in the dataset: %6d ...'], numItems);
					
					Y = fread(fileID, inf, 'unsigned char');
					
					Y = categorical(Y);
					
					fclose(fileID);
					
					for i = 1:size(Y, 1)
					    value{i} = char(Y(i));
					end
					
				case NNDatasetProcess_MNIST.D % __NNDatasetProcess_MNIST.D__
					rng_settings_ = rng(); rng(dproc.getPropSeed(NNDatasetProcess_MNIST.D), 'twister')
					
					raw_image_its = dproc.get('EXTRACT_IMAGES');
					raw_label_its = dproc.get('EXTRACT_LABELS');
					
					it_list = cellfun(@(data, label) NNDataPoint_Image( ...
					    'IMAGE', {data}, ...
					    'TARGET_CLASS', {label}), ...
					    raw_image_its, raw_label_its,...
					    'UniformOutput', false);
					
					dp_list = IndexedDictionary(...
					        'IT_CLASS', 'NNDataPoint_Image', ...
					        'IT_LIST', it_list ...
					        );
					
					value = NNDataset( ...
					    'DP_CLASS', 'NNDataPoint_Image', ...
					    'DP_DICT', dp_list ...
					    );
					
					rng(rng_settings_)
					
				otherwise
					if prop <= NNDatasetProcess.getPropNumber()
						value = calculateValue@NNDatasetProcess(dproc, prop, varargin{:});
					else
						value = calculateValue@Element(dproc, prop, varargin{:});
					end
			end
			
		end
	end
end
