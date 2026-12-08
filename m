Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713685;
	b=gCmMzO+P+2ovRc4YPmunE0JaDuWAsk5TD77EuRUPPrT3KMotSjlNhy4zpHek7sHBQ6Bj
	 xZ7jdlUxZcQ7XjttZpUwtwUJhUM3SX4YMSY35iIA+6YyWRA2G0XcRMFKqGLf7fdq6SyNo
	 WxDudrupJDSQ9UptaCjGfaz8nnBmfi6YLkAZCwZys2BHz4DtG4MxwtS3QzwDnZ8WlLeqO
	 sswowDABI0NTr+gBCKWVQUvwBbEmnB5GMJLXjeGVGCbbzwIt1vlDkyQ3f1BhzUKpTFFEs
	 +BedOBy6zp575hZcWn7GQ0hubFbPNF89A/E4ELo2mLTOqrJFZ0+pY7hSWx4I1KTHXQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713685;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
	b=eA88ERrdYeHU+NWWV4XqOElb3QNajVZEkgZUvZR28kyGBgdwn5XXWlHLwdZcs4k+xOI9
	 YBcJKQaUMm/6u2vvf28bQy0LUYqef7YYCM1kWcQM3O/IEtMgp/PqlZgrtwczxLtGUSFUt
	 CM56SF3LrWsfSgFnfAuNAbwDZJIvIF/YifudNEgZ9nCpmEFCDwfW9H/+gyc3jeSZ6oafG
	 4tfEpxVF5iH2yEoP2J/6VERzWr4SW5vfS2JgcbarWXJQZfJ1ob0rvjBcL08D1OQxrS4l8
	 bcY/yobdO16IKGiD9rdhWzjQVAg1cTFia3+w3oBxYacl93T4F8IqP/+nZ33un8urKkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="j/F8gqeE";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IrAc1tdQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09851606A335
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09851606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=j/F8gqeE;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IrAc1tdQ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796713685; x=1828249685;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
  b=j/F8gqeENcJTc2eBM4gBRvw8MQIAUnI+4JLQEL6w2QcwftOG59zVUKoP
   xMh2Ril7h55pTFUQSKmYbnkZ3eDwXXp8aCKUBNRHhQZUXu3stPMaO7px1
   rj35VLMAVcy+tYHjgJM1X2ljJeAkHTEXOM+z7aL6fMfQfrkuScC8cRu7T
   8nCGdXFnXudiuQXnawuG+MVKnJ9HERclTMMC3heI4x7QqQVEAnu56QSVo
   9y7MAIU0Pb1uNvL7w1QxvtRSffnOwNJ6uLmLbll3peHSHX2bgtumihuvG
   DjrSpCD+zzjvdjikurpKXtarysYqteMPOMdWH+LEYYLo7iiNm5u2cLVxr
   g==;
X-CSE-ConnectionGUID: gjahdUnqQJKF4ZXaqz3cdw==
X-CSE-MsgGUID: VmZi8xLVRxS1q++59j5enA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794844800"; 
   d="scan'208";a="161770787"
Received: from mail-southcentralusazon11013065.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.65])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 15:07:57 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WmYLDigKR0Uh1kvlB/naCYddn9J6r7qHMFnHi7PzncQOytMn96VjMxAW7J9oPCjalBKEQc74iKYcbT4lSOu4mAwWiJ/6X9e9XGkGB7ohl+MkzPSWZRilFplDNTWD5sU8dCdw9y4NRaqvuTXqP1jvjCahRhStBF3WoKwW/D59C2lGx0z/oSd1AbJEM8QpS5rw1XF9UqnPfeUsJJ5QOU2RRvaC6ya1/2ed9q9fnJ+0/Lu7fPMO1Qc4dtw2UHUGqqxYaSMywrXhHNl/asHV10kYQxysDzH+GFlEGC1qQU/H4Zmjbphuys7IAZbTenMlw8nKy3qVAxkSh4bXImg5VnG/jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=r+mfKkwwwO9GBEDW/UMc/p0Ho9+1Va4RWZ34MjXoITDFx4V2lZqq0DPcMHBoIuBvQz91Xia+YMm8NtyCzRJjmct8/SlUlUUj7pdb2mH0lxcnFIqEeC6PNvyRc63JMKtOVaFHLWfTki3Wj90wsEQ3a3c6b6n/fzFrBpcE3A5vQzWafRlPvLyIwiVBotXfkMtBFVU3hR2IQJkCuFRIRFSNn8Z7lOj65KzeODjKbVM58bOAoUkRC6QWqFN36vpGHjO/2VyzzEPSoLZbreGfQVjbZcDa65x7S6eUKmPenQMbQW+mylQ+Pd5/Z4HAoIINseNKLNNqxYPfCm0Hi+l4aNYW+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=IrAc1tdQy+4Bv3tcwRdI+6RF8sLVcRHV4fbpJv4vUbEtWnozyY8GzRBicOUKYx2kFHAImbHAlOPg6w2X+ZvUinA9mlFw2+4VP11/utZmAMVf8D1uqnyZfVuYa2F1ZhEU61OlB31C/r+tFtZqYIgODArft/pmm2O9ivTZCEKhYbU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SA0PR04MB7276.namprd04.prod.outlook.com (2603:10b6:806:d8::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 07:07:56 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:07:55 +0000
Message-ID: <b2119b74-7e60-4ff1-a8a7-4d60854585fb@wdc.com>
Date: Tue, 8 Dec 2026 08:07:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: tree-checker: validate num_stripes for partially
 remapped chunk
To: linux-btrfs@vger.kernel.org
References: <ca9475d084b3e258101a8eb199368dfd0e495121.1796705730.git.wqu@suse.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <ca9475d084b3e258101a8eb199368dfd0e495121.1796705730.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0048.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::19) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SA0PR04MB7276:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ad0606e-5119-4da0-d331-08df54f9fbac
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|19092799006|10070799003|366016|23010399003|11063799006|22082099003|18002099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	mVQPC20fCCVJgF6GmyZDlecFXmlmXCLQq8BYnEYsCHxZZwq1vkO4e9dFG2OJoMwfnQkR8hNr+ra0MLPnq3aE0ieHfIWv6Lyu9xAv3MhYkHAmSYBp9O2DEiIIPmQROAUvILqv6pRYpJoPNtM45g/+02/g4g2MR2eLAp6/R6gcVbiRALHOaDp/+Ta08Rj8NF26pivGZf7m2Q87PLEF5L1pA4MCl56Ox+lHnuXxIwnfFpMs8CDN9OLDmv18Q6SP043yOlTEtyhJSVCFpwGyQ3gn7HyeUKaTeHP1FyktAOuLnLjlNQHpBwK/lsN93IP/YiBx9X7NOLEXIVDuMOlkVD9S6AcvFuafvE4JHGhpXUcH6HuKcb5w3pZGD/wzz1Rc2DN2QjeF5FW8lh4nmX1sflJcCaBw0FR4UNrGJKkdtX926Wi7BqD72/pLibaDOP7/D6n3BVowp7dXWnmMBIdF91YRn1EwwSH+p8eZob28NoXisst4+xZh5lquZp5mH2TtegUsEVGhFarbOAImnk+tbu2LMumFmopgxeX1xeDtEz5vdPJo9LbGgD/EASOF9Pwlzp178LWxq8CTSReRCE0pr6iIKIPi2U5+CJdAah4iSnHdT/YTh27aM/kkr4ly2t5XIdcXQoc2/ibSwh958rWMJsGzj0QzeAvZHJ6pe1WSJbjbj6Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(19092799006)(10070799003)(366016)(23010399003)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VVAwbkV3UFBXYis5UVEvbHdXTkE4VzV2ZjFCNWRQbVV1and2ZDAxM1dqaGRa?=
 =?utf-8?B?aDBhTWhBNWVGVnpUazY1dnFCcTg3VUtuSS85ZmpkQjR5Yloxa1pVM3lCMWFZ?=
 =?utf-8?B?a2puQ0c2dXlNM0YrODYrZEFYNWU1WVk3Y2d1aXNTVjZiS2FwSDdKd2drWHAz?=
 =?utf-8?B?TkhIajY3SXp0aWV1SWcvUEwwc3Q1WU5ZZERsNXJtaFh3bktaVWVIcUFVOWF4?=
 =?utf-8?B?amVla0FUVUFwMTRkbEM1Qml4WFhPQ3hQYW5HRll2WG5LWmIrWWZ2NWt2ODA5?=
 =?utf-8?B?OEhVMlg0bkRITTZLOW9UdFJxYm5mRmkxaUVaeFpaaFJ5RGNqcWo2NWIwamJy?=
 =?utf-8?B?WkZzT1M3US8ra2Q2T0o0QWVZd1loblE3Y21ENC8waFNLT2tWdTBwQ0dHMVk4?=
 =?utf-8?B?MWhNaEZRNTd5MnVZSnJOZm9oTHRBeHFIWERYMU1XcW5WUGdrMXRiOXZWQk1D?=
 =?utf-8?B?T3lIUG9zY3p4b0p4ZklmS0xIeEJENE1sVG5JL1pTTDZ0WG1IVzVHUlI0NHJX?=
 =?utf-8?B?TGhRK3ZrQ1BTRnJRQktBbk9USk1EdlVmU2MvSjRscllMNzZzck11WElHNnpz?=
 =?utf-8?B?UGhWUWtxaHZzRHR5Qk95eGZlK05PSVVQSU5Sc1hhRXJUem9CdTRrSG80amNJ?=
 =?utf-8?B?UlA2RjhtRUtiM3YyMER5MjNicmNJOVVLUlZ4aXFPRkFJOE0yMkVJZTJuTWFu?=
 =?utf-8?B?UnRPbWVNSHNFQTlKY1JxamErWTB5ZzZyUU1ySy9ZQllRWHdsZjkzK09EWkE1?=
 =?utf-8?B?ME0xMDlLQWkwbjEzY01VQUZDYWZCM1ZJbVJsa2dMRXp2Z3BnUmlGL3J4ZFcx?=
 =?utf-8?B?VlJQdG56M1NpWFIyT3ZRdDlxNlFTYVFuTjU3Kzh1azUrNTFHcG83N1l5QnBG?=
 =?utf-8?B?MWdCc0o3SzZjN2FLeFVIQWhzK1l2djlRL05DVWNtb09iNWgzY0gyKys0RTFD?=
 =?utf-8?B?Wm1OVFVGU1JhRlNzbytZK3B1WEEzeHdYc280aFBGeHRuRVdtWjF6bUVGRjZp?=
 =?utf-8?B?YUpZb2NSSHNCT0lMWGR2RlArSjdiZm9zU0JvdEZsaDR0c1MrMFZ6OXRVTkNt?=
 =?utf-8?B?cTB1SHp3WjBtRDdjRlVHS0ZhTmJCMFdXck5qblNLaUw3dldlVnM5OXNKcE1T?=
 =?utf-8?B?ZVdsMnFPNG1qVk5NNEs5cExOMlltRjRXVFp2eDROZnU5QWU5L1BqdFlmQTRh?=
 =?utf-8?B?VjR0c1J4Ukt6UFFCRXhHSnBpUDVxYS9MdDQrU3lMeGJZb0twTE5kdVhPTVhC?=
 =?utf-8?B?eUl6anBZTzNSS3FqZVhVN0ViZGJheVp6QWhqbm9ZNE5ZQ3U2NExrUDFYZEFX?=
 =?utf-8?B?UTZiU05yVUxWd1I2V0ltRU0vcWw0d1huaTVJdnhFN2pkd2NobTNFRnB6ZmV2?=
 =?utf-8?B?WkVZNkZNdG5vQmY4a3F0b0wyK2VSR2JUalBKOVhyRHI3R1g4TWNVMmszRjhF?=
 =?utf-8?B?YzQvdy9qanlwdkFCMEhNNHRNVHZWTjFKazcxYzVGNDJQd3M3OGYzQndZOGkr?=
 =?utf-8?B?T0hBaWZpNE02MXpDc1dUemVxUzhwSTB6T1lNK0ZBdFNzQk1XMEl4VmhYN1RW?=
 =?utf-8?B?ZzYrVlo4VjhCQjMxM2lteGYxTWdERE9pajdTdFQ3ZkJoRDF2Wk55NEF0aFRU?=
 =?utf-8?B?eWxXVTVsc1BDWGYvZTByQlVOVk1zRTdacnFVNlkxZ01NU3o5RUhsclZHNFBq?=
 =?utf-8?B?dlBTd0RFNEdNOFgzNXNPWUQwVm45eUw0NHhxTkN0b2ZiSE4wVXNueDRnWGpj?=
 =?utf-8?B?bXJxbGRkcHdKR0JvYjZJRVdUTmVGV0xMTFNGK3dyc2NYMTByRldBaEJ3NHh1?=
 =?utf-8?B?YmFOWWpqUGVTbEFycDNpaU9TS1p0eDRZcTBDRTdIc1ZoNm5GbWxidWZYVENL?=
 =?utf-8?B?UkQ4VEFVeE1CTTBJRy83RXA3MCtDaUZRSG9hOWgzQ1h5Wk1pVHk5ZzA5eGZm?=
 =?utf-8?B?R1hHRlVtdXV3a1dHcXdab1VUSkpHVFFQdXhUZEhVcW5vb3dKa2xUai9iN0p2?=
 =?utf-8?B?eTdUYkxhVzBCRFdYUWlEMEVtZjFnSnkyVXhid1Vnd2RMbmJJVGdGdmtJKzlq?=
 =?utf-8?B?bFI3S0Fza0FBWmlpbXZMSXpRUSszanhkcjd3SktZNHFoN3BKc3FPYjF3ODEy?=
 =?utf-8?B?eEVHOGVwOHp2WW9vN3oyb3NtVUhtUW1Hem4yT3FCaWFDWFBsNVVUZ2JnQTVt?=
 =?utf-8?B?MFhZWVkwNUU5eXU3S3R5ZzVEVW5DUFlxTFlQUnB2c015Y3pneXdBTnBTd3dQ?=
 =?utf-8?B?VSs5RTRKbU9UT0V1V3NWb0tOU2tZQlZwU1JGYTlscGFLQVdGSXVnQTJuSDI2?=
 =?utf-8?B?eVFubjQvNjRFL28vSDBMM0hibGJiby9ocXdkekE5dUZCeFRHQ2FmdEdHdVpz?=
 =?utf-8?Q?sJxXai1aEZzCbQem1DVSYKZtuWwUGzkfXSFSZUy4jALC/?=
X-MS-Exchange-AntiSpam-MessageData-1: p42eACf4sL/OANTYSqAxJuI/A8Y9tPM8A2I=
X-Exchange-RoutingPolicyChecked:
	l5VbPCD70hBdR+doksy8LHLcrZifD83wJ0l3x8hyHqPu0sorDfnIz/tvIS5u3t5JxFGkmgIwZ90QkEhyjHnIIK2NazL/Pog5YfBQeiruLuYAioYjSFJHIYoAyQyg0C4V3bfk78QTgL0p1oeOEwfeTTAbeK9LYjKxyNBedHx83BuatV3Cu3IW7iqyryXPCaHM3Xi+OwbRnddd6yN4iMa3gZ9q6sJrz+tXRNXrREIRYPplNe5tchCLIbXsZrZOhepL8w0b86TrYUSCPvrWJl4K2lbRxCNYF8XCQnxBTA/ZVdLpuk+7U6zhNAEr2x3Pyjxcbm8/b7aztJXIsiyiD3eJLg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VpnXeU+j+Zyi+s1ixbwnKZ9eJ2JXowL9lFl8lcxGlisjnFy4C8Zxicy8V+rre5NJf3bhEW0s8MDtngGZavVE6fQ4iKq+AZ/lOpb4n4U7E0LViCTMNFmmkZsans2DUVjU0V85YIZeQZxQDmYjP+MAmLuudNDDBfdUxv/rLvS+CphdySV5q0i1tjDr48ZPmU2EpjWiEMVD3m76be6urLfD8jUAFlLAYI0ZEPM7ZXiTuuS+5+D1URXxnNdKWt50gV5bW017YpKE/zeMI9dIOVLianBYoBtbPAOCmNfB7aHnYaXrYBtz0yc+2xTDVTATcD3g58WT/zgX9Y+ux+xBaVEUdAt7IpayqE2e70rT9cLYqSiSOOSzsRkK4bMinqXMWHWzjTsAhfYIGGRcVuA0qcrjnWqSiH5qOwAh4yxP4Q6Vl3MhXAmN2eYHhc9ECfAnJDPL8mzoKEsxVigbyX4HYaOdQdLBEFyjtmfbL4SXd5c617bRIWa0nPlXZzhWdrFi7zWstXCPe2bnQPd135COyocQ/Afk+CGygQSgKw9VnukswsQauKMMPHaQgxEvpt3sbvtqzia+mO0Y7of0ux+tV50fKzNox9w5qPxvEAkDHT0+mUM4bEUdKI5gd2NAAZsK5uRI
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ad0606e-5119-4da0-d331-08df54f9fbac
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:07:55.8541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YL3hlx8zmTFckNOhQ+bou7ew5UgLTTBkbQuXGKRdMM1QJF41Oz7OTMKpHrcrMLKvD7uI4Zawp/eZ4slNW+VRLoRLUl8KjEdE7MnMNs98LhI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR04MB7276

Looks good,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
