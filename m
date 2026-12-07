Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662090;
	b=yUHEEAP4r4gSPiaQkPXINBICT9gCUZgnoF24BSBO6pwAFiViRQrlF2LwlBzoRKmQBUss
	 FeFGOh/SJ9+W5AV826utybRvQ7NX9qbRDuvZ+z5TbXRPvPLrx7T/ZeV75Mn9EywnCjzUz
	 6AE1yAIieFK8ZUPvBMbnl4NzvxnRK1pcQNz0a0MZe+MWmuJ0D0X/fjcvHTiky1Q5bR+Cx
	 qCK3YIMMxZXWJ+w/PZZRsLDdNVd2wprF7HkLlIe2vqYOm9ewVKqZ4M4/XTpKxLAiADPnf
	 Fs2JikoQA2JVAv4F4529iPOnyBI4hGnHJBNPlsx3qSRcTgrwq+ViOCDuF+9DcTLF0kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662090;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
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
	bh=uXRokE0WGnh9AX7sTNLtk6L8QXRtzLJR+eqgfNWmYD0=;
	b=EqUEUtIvAe9OJaRLgWvCzd9O7LtsZxJGegVa4dxVA/2oMOaRN5Ho1lVghy+u1aVnE9aL
	 XEpJ0ifJOz/LTFKwTL15AFXpQPVvsbcaBlQV5/xptsFhwiv/KjAAk1ZhFFNZHuPslKbkX
	 7dZFVJ7fTXqkM7m3F8kcxmyc34gzzO+jpRN3xo5tlXdS52aVwZZDLCEnKulBON8e2Pao1
	 mFZL6DECJIHNJU/j1og0jxncchFS98Be5BLBYEzs4r5GRuCBw9+c0Urp2UmsfXYcFOIUu
	 IZOLf0KjkaG+K9bdcnfjtYI/5xPxlz7WGcuSFlLoLrGXW8n20f2hdA6yYI7YNejh3HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="rAP3/C4f";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ghAw6XoQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1ED606A321
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD1ED606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rAP3/C4f;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ghAw6XoQ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796662098; x=1828198098;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hK8lxGnBMuh+jVvl3kMvb6o2Ycj53Zw+U5CfVaVoWYc=;
  b=rAP3/C4f5uW/RvzQ4wQgufMY/VDnBfG5azA5RSJ219jEbjmJY/pC9LT2
   w84AgZKiktgk0J0Zdb5zcQDNnWd/gv35CUBpPJXj50Li+832y4VUWE2ZV
   L8Cq0PSWty30qA7mxrLldmh4XgVFqCrJ3pUhe7U2wQc+nlnv3YXR2V4Hx
   6d26vjmUsuswX++rFB/x5tiXZWEpeuWBn1zIbGZarXQaRXANZSvTPxbqM
   M0nQY9OvOuxeFAVpoqoBX2dFXhsFylZEgpEqJn+Qjt4c2J9+LaDnTE6Nq
   9F++GXFzczaLVjE2NHcYTzw3n1/KaUFcdqnRw1woQAAyc9frDaDCM13vY
   w==;
X-CSE-ConnectionGUID: Ybm9UmasShOOVQYnFZmNvw==
X-CSE-MsgGUID: pL8czy4kTtuRhRurpBRoSw==
X-IronPort-AV: E=Sophos;i="6.29,84,1794844800"; 
   d="scan'208";a="161073062"
Received: from mail-northcentralusazon11013040.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.40])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 00:48:17 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uWzDFpUqYTfpF8YGFTTaC44iICM3mVDU82ykX8NI8dMpOQe1muLeZM7LJ4POaK0smK3g1SuIqkC3EK+Laqrxiq2F01V8zdxeHmqx7yFrkjh8JshH4yAbrTF4TuvjoS5EQw8VZF9mKSJJBQPcy7SM+g1/w9MsCprdIGJJXSDZpqgdyNIzc1PUkYpXG4yx7R8Z5ubcf0PpQ0L6ADbDICwWuABVZT5y/s4vKEDyBmOCWZrINLderPrWZALM1uuCxd4xX+O6LwJiqBN72jdnZfwVbQrgZFZ04ZCXn/XUtZyYhJcFw7CWMkr8QRCWNaArlb6+OpoAki8GOb9GFb/Pz9WswQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uXRokE0WGnh9AX7sTNLtk6L8QXRtzLJR+eqgfNWmYD0=;
 b=xPEa0Izyd5mOiRWp0GutZkbpRhX3aV/GVqBaBP4rQwTW42620VFpqzH45TF5f7NQMm56D/htmBXOtHP5RphhAAlMpkhfmzQ3WLL8h/QGHIAlq2rxhQbpgo94acOeJSBqlxMD4fEfFtsbg6qjcygjhEzx4P/COlmZmbsLGW9mu4H5xpssndWIYVqylBfdERr5nHAOd9+6RkGvWMJBxCqVxw+qsYDPrVXZJcKQ0RFji3K8cZdnHbA/oiRQv2SXR68oaQgQw7no5TNuWDiIxPyIXkdHQRFJ3KD4XNbaamXzfy8tTrUJLFXd9etDYgMVp25rf/1mFBDftcxb5kRgDD0TDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uXRokE0WGnh9AX7sTNLtk6L8QXRtzLJR+eqgfNWmYD0=;
 b=ghAw6XoQfl7lmFa8p3ASzpOwhJDGK3Sud/jtO/LB92N5DdZj/KzA+hjUAfYlpcu0jo9ykuRsrleFm3IrpKpmO+0wKcw8yKSZ8RhFCe3LMtP31cU/URKasbAMWMZg2sw94lq0Zfds9ZksSLxA9HItzJFXfrndrp80qidSyln4XW8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BL4PR04MB993884.namprd04.prod.outlook.com (2603:10b6:207:303::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:48:07 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:48:07 +0000
Message-ID: <8a4b8e4e-2003-4844-9513-3d4d8c6036f3@wdc.com>
Date: Mon, 7 Dec 2026 17:48:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: zoned: don't double unlock folios when
 cow_file_range fails
To: Filipe Manana <fdmanana@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Naohiro Aota <naohiro.aota@wdc.com>,
 Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
 Damien Le Moal <dlemoal@kernel.org>
References: <20261207155606.2837507-1-johannes.thumshirn@wdc.com>
 <CAL3q7H66xamCM129O9fW_FMQwp-a9vazdsG8X7=Mi9JwYSxDuQ@mail.gmail.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CAL3q7H66xamCM129O9fW_FMQwp-a9vazdsG8X7=Mi9JwYSxDuQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0031.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::9) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BL4PR04MB993884:EE_
X-MS-Office365-Filtering-Correlation-Id: 59335a57-0b9f-4fd3-2aa1-08df5481de5e
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|19092799006|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	iz9MPExQOI5xY+8Ew4ztGVROWCnYF/IJYbYfInLEF8CcZkuCBADoeKkW8+cx+wRfBMJeLgKWaWp8EzhDH57Y6QoEQA73itgsEHEDiJE4xJ6BlMT7Aa5lgkswhYgtTwjLrXktkpfsec9EpgzL51CG8QMLap0beT/rBWcq66XhxA92jhC6jt9VZ9NSS0CXFq9NXbKzHohZy0RtsSVua401zzzswgHrPdTQX0z2UV3Zm3V0U4pTfi/LpJAz+J7mRQ9a/SA5xVQ0z+jxsIVp3risVcyERfit1bZqFFRhP5BStXtnZPDcHvuUWNl+3oJ22BHxqgJB9Jue5I711TgdIrFIBZ7wHiZ92rrbmn8n5Zia8TCv1BqMl3jIp8Qjq9lhoSOG6T8N7Sqvd0lTPdgXViIrodkH7zuM7IiLB/d6UmK/UT/qJLPVaOFV32/ya1gsNYQ2eDQiFdBOleZHcY3gZ4ZAbE67QUvUknNJdqzvHdkx22wcIt/fS1G0BETxu7gsNYGTIYwLcZRVvMPqw3Rv8Ge0aykhC+q/ZotHlvEVs/6X2a9Wto/vTXH7QkYFBsjVBc/KZyL/dwbtP4kOx+Twz0Bg4OZZH/yHSb7HTfwDN4Xatkqll26QUi+VLtDz7H9waZS0PyesR//mq9aK0h3FVd9LYIvq5NAS6F0SMJ+5UUR7J3c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(19092799006)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QzNST0ZWcUoxOHI2UjNTcDVuSTFhT2lLakdUc0tZdmtsL1VqbGo5NG5ITTAw?=
 =?utf-8?B?VDUvWVc0QVF1WW9jTUZWOTN1ZmdkbjhvY3h3L2FWdlRmd1hkQ0ZOd21TTFFN?=
 =?utf-8?B?Z3BhbXgrZmxDTmMyTmwrKzBCRW1UY0E2L3NqaEg4eEZIQmYzYzlHYTIreEY2?=
 =?utf-8?B?aU4rMlhsMHZtWGJWZy9RWkpZNTJrbVJBQ2tZeEgzbXRtWEJlcnlBMDY4UkYx?=
 =?utf-8?B?QnJ6OUE3Mm40WmtZYkVJWG1teFdBbFpHS0MwVmdpd2tybEhZOStmRmp5c0hh?=
 =?utf-8?B?WllKYmx1eTZRNzRoVnkvaHZCZ1dYaHVjd0t4TTU4dm0xNU1wU0pLUVJuNUlZ?=
 =?utf-8?B?S2FBazJRNHJtaDdTZ253c1ErN3h3M2ZtR21LY2FRc09SelZXc2Z0K0hnQmE4?=
 =?utf-8?B?dlAyMVBGZjJtVFFyck8yUkpPTVU3ZDJ5WVZEK1U1a2lVYkI3M2EybHIrMzNR?=
 =?utf-8?B?MzB0S090bGNYVXhFN1FvZ3VoUkc2eTI5SU5CT3hyOHFseGJVenV6RzBZNXlC?=
 =?utf-8?B?bjlWT2ZObDZTbHFqZC92bEtvblM3WCtvZDhocElxdUlmY0ZxRGh5Ni9qSktv?=
 =?utf-8?B?Q1lKdWMreU5kVGhMajdjdDg3YnBlaDB4M2xNSXZiT3EybDkzZnRVNEdRbHZG?=
 =?utf-8?B?ZXdkQ1h2WVVMc2g0YVdIOGYwcVhtS3o4T3FlN2lOb1lrSEd4QmRpcVJTOG51?=
 =?utf-8?B?dlVoZ1dHT0dxTkJ2R2syK1lMUnB1K09FSlBrakptL0VDYzFLcnB2dS9icDk3?=
 =?utf-8?B?aHdUVE1vUnIweHFxdE9VUmlHaEp0NlBIMlY2SXJieldMS3Fjd3pmU3RRbWIr?=
 =?utf-8?B?aXVrQ1lFS0oyakREcDIwMHI0bXFVelBTTUhLdUN0cDBHZHpFSkFYN1laZ09X?=
 =?utf-8?B?Ri9zUmxNMXNMVVVKeEJ5NXVVNWFBVmVHVDgyb0ZUajZkN3ZibW5LNnl4cmtD?=
 =?utf-8?B?cGduc01xa1BwV0hnclYrV25BZkJtWm1aSHY0MEs0YTNyY3lTYzB6bzhQd3Fv?=
 =?utf-8?B?T1E0VkNNZytTTVBtM0dQK0xQMjZSY2VJemYvV3NQcjhMYW1weTdta0tCYVI3?=
 =?utf-8?B?TTZ5bU00M3QwTFJ5NHJPZ0NGdW5QQkl0Sis3K1pDZGhNSi94ZktWSG1xNlF3?=
 =?utf-8?B?TUJkVkRzOW82TzZWNkVSMGNmWWNaQjBWdWlmWGREcVVEanFzQi93cFllNm1G?=
 =?utf-8?B?dUFSM096K252T05vdFJyNW80RFZJbTNka1k0ZjVFRE91b1FwcGZncVFOWkJP?=
 =?utf-8?B?bllYMkV4OUFmcDVCdjZBdFltYndoZEEwV0dsK0F4WHprZldlSmhCdGE4eVha?=
 =?utf-8?B?QTYxeTg1SjBJS1M2b2grQkloTE8yVG1BQ3Q2ZVRUWlNMRzlRWU9uTzRkQm1L?=
 =?utf-8?B?RTNtS2YrL2pSd3Izb2svVWZBY3pWYzhFNUF4L05JK1YzWmlxN2VESnRNWmp2?=
 =?utf-8?B?SGd5VUNLWDI2WWdZWUE0bzZvZE9hajFqVC9hZHUvcVI3dllIK1dyQ3h4aklG?=
 =?utf-8?B?aG1XMUlsMzFXUmtlcU9JY2RmZUE2VHZwaUFQMTdDYXFIMHI4RVQrN1Z6dkth?=
 =?utf-8?B?SGgwSnVlTzE1VmpyYmpMNENiUDdJYUVEbHpZYS9CS1JFdjYwdjk5RWc3VEdk?=
 =?utf-8?B?TDZHbk00YWRsM0h0WDJJcE1WOUJidHBEb1AxeTh1SlJyMnBIQVBpME5oRngz?=
 =?utf-8?B?a2RNeFoxQ0ZsRWlIM2xpS3UxY1pPMEF2T2tPaEs5UUtyTEpyTlczUUVQYXE1?=
 =?utf-8?B?VURwUkQ5RFhSL2I4clpEOXdySnk1RUxqSnlWaEVqbzRqSkcwQ1RxQXhRTFhB?=
 =?utf-8?B?SHdqUmZpU1ZDRWpNUUQwSW5YK0pDTVkwWTZnakdYaVFXK3NPOGlRTHI4TEhh?=
 =?utf-8?B?SkUvalB1bGgxcllmQlhwdHVEZmtmM1YzNWhlOGp1VTBNNjZ6OTd1UWxCdXhy?=
 =?utf-8?B?WXBUeE1TYnZBZCtUZU5DZUtHNGFJVzMwN0Vsa1pWS1RyQlFLWnRQaTluN3da?=
 =?utf-8?B?K1RrYjRabk1BVG12eUlWTTk3QTZ5VFhxaGwzRWkvemZCRHJXM1QxSVo0Wm1C?=
 =?utf-8?B?aklUZHNYT3RLeUJ5Z3E0azk1TUdYVHN1dXowc0RuZExHZlpEKzJ3TXd0MU9m?=
 =?utf-8?B?Ly8vWmprSXR6a2hUOWU0dXBMb1prTUZMVHd6MmRGS29VcTl2dnZFRC80WGQr?=
 =?utf-8?B?NjMvQzJSMFZ1Q0lQQVZUQzh2cWY2aGlFTjhjMzkwRzdHK08rNzJWdkNrTCtN?=
 =?utf-8?B?cDYzS2paVlNSZGJPd1MyTzBtMzNsOUREeWd5ZFFrTWMzQjAxQjV1c2FoeTFF?=
 =?utf-8?B?dmZhYTRERVU3Q1BRbTlad29nY2hGUnpHUWdkbTYyMXF6ZG1rdEpndE1rYy95?=
 =?utf-8?Q?zmM0PjKVF03dN0gdkQf9dLHgTF/doHZ7r7xmQBA3gx5Q/?=
X-MS-Exchange-AntiSpam-MessageData-1: FO+UJE59Zq7CMeFllVWNCheQiLCC6UaxkRk=
X-Exchange-RoutingPolicyChecked:
	k/4eGaNaE0n3YdeleEWqk15oNATpjdUuw9XMpcpi5P+Kxc9wsjJOwQzIoONhNoSqJt598YIZW8VNhpsMY6niVJSfx9sdZPvy3bhJV/XpXConSKNrczdlVNNpP0f7ap/tChJMZp2mQ+Jiv3k5F0n97KZN3TcA51GBjgmt30V4R4aw5oQ4ISJuB2E4Vb0bjaR8NIEARJI8WDWhXyWWOO6WyCAVYgV5wEV5WYINIHqKoeOyJkrkncFXEi2CvnI91JdLT+lLZTrEXOIOyVcBOouhkcCnGDsex3YKCer6Ktz9IYc/sIQRuP/ZkE+aB8PLLXCwv2/T5FKjf45ob+CN8cnxvA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Xsxpi8idSpToRCAEY2SeDGMmPfjKGuo5O2aLOWCJbKfZAziDALU0iFDqAftGYwRptG7eKWmiwsLV0LNnU2GjBupQMISC+lK5dp6n6UnJ7fgVk5tmXKgOxhEWyyMhzfp++W0lS1bLa3U5NAf/b626P6tZL+/os737sD5IVCFCzRF2txk2blESGA6yUlPKwN1ANUcuY9BKzJ7JdLd6IEU6lhCSTbIKcoPH7k9ju+FC08f3Pb0vD2S5qPcEOrv2k52DSkNBiuGBfBDKgNaqLM8zNSOebcwOoea6SYrGv6v4Txr9PWb+z95HvuJ0H2aGhL7tp5jlkhf+1Bv3NJZqpBH728haXB1xIxn2XBAeCQ/FfGUxh68RxkUX0iZo1s2Mw39HrLt0BiAiKFV+BqHYr69oySdq0IXtvJS82/Np+RCUlawHkX2VBhkht22Fxs66C21awJ7my1quA766aFsdXzk/FQLdK2eaL+2xZ3RHwyemgbvNSSLDta8GhfC8hNlVjI8v2XyMSt8s4Vx1/xvhaJWp50su1RhFqfsxCtKbSzLU6EFgZglaTR6+ij4d/unf9rNWcGzZZgYUdzxMKydY6wWJ+wsyJx2nAVLbQ0VBtc9BQKo9ULmamYjZKZFcrJAqd+DY
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59335a57-0b9f-4fd3-2aa1-08df5481de5e
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:48:07.0138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ThkqXzCFzw5wIq7HymEJr9AG9TgTAMiJU6sSsci6ySL0cNAItb76jjFuiswzAheEixBkCsTYM9SK7GCjk2XMCwPPKWJnlIoA88R6ZHFIb/o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR04MB993884

On 07.12.26 17:42, Filipe Manana wrote:
> On Mon, Dec 7, 2026 at 3:56 PM Johannes Thumshirn
> <johannes.thumshirn@wdc.com> wrote:
>>
>> When cow_file_range() fails halfway through submitting a range,
>> extent_write_locked_range() already unlocked locked_folio for the
>> submitted part, so the caller must not unlock it again.
>>
>> cow_file_range() recorded the error and cleaned up the rest of the
>> range, but left the blocks of locked_folio in it locked. End and unlock
>> the locked range.
>>
>> Fixes: 898793d992c2 ("btrfs: zoned: write out partially allocated region")
>> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
>> ---
>>
>> Changes to v1:
>> - Handle the case where locked_folio == NULL (can come from
>>    submit_uncompressed_range())
>> - Handle case where async compression already unlocked the folio
>>
>>   fs/btrfs/inode.c | 15 ++++++++++++++-
>>   1 file changed, 14 insertions(+), 1 deletion(-)
>>
>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
>> index c857884b5155..0a9c5f429c3a 100644
>> --- a/fs/btrfs/inode.c
>> +++ b/fs/btrfs/inode.c
>> @@ -1657,20 +1657,33 @@ static noinline int run_delalloc_cow(struct btrfs_inode *inode,
>>                                       struct folio *locked_folio, u64 start,
>>                                       u64 end, struct writeback_control *wbc)
>>   {
>> +       const u64 orig_start = start;
>> +       const u64 locked_end = locked_folio ? folio_next_pos(locked_folio) : 0;
>>          u64 done_offset = end;
>> +       u64 unlock_end;
>>          int ret;
>>
>>          while (start <= end) {
>>                  ret = cow_file_range(inode, locked_folio, start, end,
>>                                       &done_offset, COW_FILE_RANGE_KEEP_LOCKED);
>>                  if (ret)
>> -                       return ret;
>> +                       goto error;
>>                  extent_write_locked_range(&inode->vfs_inode, locked_folio,
>>                                            start, done_offset, wbc);
>>                  start = done_offset + 1;
>>          }
>>
>>          return 1;
>> +
>> +error:
>> +       if (start == orig_start || !locked_folio)
>> +               return ret;
>> +
>> +       unlock_end = min(end + 1, locked_end);
> 
> Btw, we can get rid of the locked_end variable, initialized with the
> ternary operator, with:
> 
> unlock_end = min(end + 1, folio_next_pos(locked_folio));
> 
> Anyway:
> 
> Reviewed-by: Filipe Manana <fdmanana@suse.com>
Yep we can. I'll do that when applying, thanks.
