Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047482;
	b=hb/9Uf8pHmIOe21PtewFVhAhgUcqQNDmEDUkVVEMPcZBwr8k3efqHn7D8RG3i4W/ZprU
	 IL8EVOBGIlAsJBDQl7V5DYKxg2Avqjc+otbcLbtBodZvYBuY2avaCbe+qTTbXmUu5Nfqk
	 s8W4R/XaOGx6f7eqaOIQMuik77tM7CMQdkuhiv7EL1PEK+2huu8I1qF+db7xq0DtzDyrn
	 t9Dm5pkT5cZmHgLotM55tyotPhjwUD7r9fNLNmNKQ447qPz2k7jkpniC+wkKgbh+xKDSy
	 JfzFxsqSToUizp/qsOUGwgFLMLF2t1UnWoUpHuwgTfNZMlEktpR7QMKt/GW57L8Y2aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047482;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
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
	bh=PCoaVZuGR6lG+5lkapAqgzlMMBR2wbav/s372PJ4yOI=;
	b=IcJP0gRlSmRws5OJfFoEVXDg6w6fFKx6YgWuGE5TEbCQl9AKpa5Xe+NgSjyEdh/gxppb
	 bj6/jGFjVLMiMHIb4oGTCyyOR3aWkqCCp5hnMnkC6ZM5kGMpXht10MXio/tBkLbkgk9Ba
	 9BA3zLj8mHjjNmZFXx5X9oY2pAj5HkMszKf1hPi6Sjvlx7GeIGa//tPsGX0004AeTzoXM
	 3aM+xvclwP381rEH2PFDBSTIFNR5eP3M9k+v1HDMaiX+i+VJiDfdXRcqx4A1zOh6ZhrLR
	 Pbh8w2vegZvQ6GYDHqvdteiNVzjjc/7kOhffbBe3DoN021ByoqsCrrWiH3CSJ6D0d9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=lMAC17jc;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zfHq0YIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734F9606A331;
	Mon, 30 Nov 2026 14:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734F9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=lMAC17jc;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=zfHq0YIB
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796047481; x=1827583481;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WAKxMCMwwRWqHSsr8KEhgpQgRNpnGWbMA3K2dIfjd7w=;
  b=lMAC17jcpBqK5Cq58dhwzeY3HRjXtXlW+kUPYQRvfZd8dLAFLTs9RSRr
   Bc79WQs0IBgDuyPt+TAvCInztr90zdaaCC4KUeSVPx+ZqbtTQJJcYIqa/
   XfxQ3GLyQ7/fPYkUoeZhy3Xcka7hKVOVh009xRYXH+Sc3zxcyBripwi1L
   TCdJYn5mL3ifD7dGu1lxBlf7dEkzDAX/qU09HDJqFB1jWnqMM8JqsUMwD
   h2ldfiVSXJAl++m5RLHFwdQHj8zEx4GP00+HxZ125b/YuEoh7cDMUNhWZ
   XCCn9+t89qCx+9xw3/5J4dCOOAHxZIsm2hRbH0ifgOze83FLDOqO4oIjq
   A==;
X-CSE-ConnectionGUID: ZXJX0dSUTuGrPd6WLQStJQ==
X-CSE-MsgGUID: 1Q8hxRWjTgOT5CWhHfm6sw==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="160483226"
Received: from mail-westus2azon11012024.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.24])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 22:04:34 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kg6a7s0v3nLv0jToVGzBJzQguGE69ZSG5M+x7UoC5W7HBmxonIINW0FlsT3oXmvDV4rrSbxhGCxBrAlJAFmvg7XEPelYkQ9p3Xh74FWQS0VUSCsBjZRdi4EGQP1ck2vC2zzs57L9mvEPPi2O0rJvcqF/JdRfZsDbDrv6kaRSr7fCjGFmO5BOIwb1AxjPAvmx3nh9sjrEKDZZkMsBR1PDYcLT7y1k8NhWLXH7pGbLVRtzKitGfeTdXw4/pOYivx2I2wvrpJvODGvwG2auKl9/pd4qkfCpsUi6INBCdTLvDqXXV66MmgFa3b7mWxwiWdJD/uEopkEnUGRVIK4tc42Ipg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PCoaVZuGR6lG+5lkapAqgzlMMBR2wbav/s372PJ4yOI=;
 b=PCxTmRx8447lJxJ5zCWwLrEWfMZDrzXJpCUyvbPMNzav79zE4hWBi7An58gUhKo3v8bZiZS9POdc0ljI2iE2C2ZNrUG1G4kiKrXk7HuoXoAIznptNTCPru5fh6d8iUTenZfdBLEvZz5POET1bci+IfUc9YsBe0o1iAr9+tTBkzrLOIbqseXAX/KqI4RC9KcXvVCqueMas9f1m8sB9VuHv/+fXHKYgo6Da18dauU//yAODywdKNjN9Ex71Gr7Riq12hkt9Pl5vKsKnBSkSENbhiotbfEAeVOUwwFmnLDy7JZB8TsjeEaIVp9PKRvwpO1yGftaCy3eb3TbeyaRNPPp3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PCoaVZuGR6lG+5lkapAqgzlMMBR2wbav/s372PJ4yOI=;
 b=zfHq0YIBf7imVTEtrxv8XVdkYZzofRu8wIBBnWexUOAuhj5z8Ky30fqbqJEnoAxIE0tS6oilD4k/l2Gnkq202tVJv+eXatU72nDquvyk1uuySvJAAPF+DmN7HKbT7jKTd7bGgteWhr2zVkxHrcNvLDim9sV+LjhRlPbSOXCVNDo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CH4PR04MB9458.namprd04.prod.outlook.com (2603:10b6:610:245::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 14:04:08 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:04:08 +0000
Message-ID: <28009f99-851d-4900-9bfb-470604df3a26@wdc.com>
Date: Mon, 30 Nov 2026 15:04:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] btrfs: zoned: wait for zone finish works at
 unmount
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>,
 Qu Wenruo <wqu@suse.com>, linux-kernel@vger.kernel.org
References: <20261129235226.459661-1-mc@raidlab.org>
 <20261129235226.459661-3-mc@raidlab.org>
 <78aa9b15-7e26-4481-8c2f-77834137c5af@wdc.com>
 <CzunFTasD-XCbs48-aH6OEMA2cnQ2I9EJshZB8JwHu7GSzbtrsMunbbwIsvvGjzttmMOrIsS6joQC1hHXdGLi7eELkqKgdc1FKWkxkdYLRA=@raidlab.org>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CzunFTasD-XCbs48-aH6OEMA2cnQ2I9EJshZB8JwHu7GSzbtrsMunbbwIsvvGjzttmMOrIsS6joQC1hHXdGLi7eELkqKgdc1FKWkxkdYLRA=@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0447.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CH4PR04MB9458:EE_
X-MS-Office365-Filtering-Correlation-Id: 865c100d-4c88-4388-c3eb-08df4eeacd10
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|10070799003|376014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
 44ghSb8WmIadXcsR5RAEewCEADHVfRm7kPHIduKFwUsHEMBbsGioIOlgkO67F/Wr/YPviqk2UW5aDp5uFb7rpUxl0aOK7fe66bRa9/Bmvhg0J7VdWZ3cQa36I1W1t0dQsCzNHamlZOGJxRiOT/ZjXpqnEZoSwxFwJZe1BPZo7OYDpowAnLPf0miH7rqu2VJXwzrT9SdQsH/pb8q0seYDNTMocpwU1rgBKliKmck78o0nSnUzdFs/Nmkk3aqDSrsA2ml4b5kqIuTzPLTxRpVLUCOdVpTvRC5548R5w6LGwroWI13O4cLtz8Y2eMQm7qVCcwl8T1cmgeXuXWwlkGuRetQwxHHgNFAnR3qx/folo7oI6UsNxQk3KbMdnJVCVxr3tZMqvEc8BA92aU/4Uu8InE9shF/krTMoXfVZeqg/E4vohIN4Yf+ot+eQbc06OM7LsKFCFe2PqMHjGhFbIyAkMBmUchkXTgTg5OzDfz2FWSplDn1M55dHT9zx4Lu66DQ+h7V80Xzg+kKFuE8rQRkwkmg+aEJiaiTo4ukFIUc2Z1mvp+90ADrKTB5AAbuQMYaplqB0kcZ7bEGJb8w4kXzzfOelb9IlO+dPRAbf3i/U07E+VOYVe9C8KV7/3yCyYpMuWbqIJaXZGuhzECD/qXAgzq9hxmhmZpE6jq1forZdyqE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?enQybkt1NjZFNXFvYkw4NkdJNTMra2hMNzg3NERCL3VhK1RrRXhoRjBMRUVh?=
 =?utf-8?B?SEY3L0VYNytmQUVTMDZUT2RLd1diTENlRHFCV28wVExjZjJHTlNBaU52Vk9P?=
 =?utf-8?B?OFRZdHY3TCtBQ2V3T3RDd1BrcEVNdjlFYUN5Z3MzTmptZ2E2YWFLMXBSaDVk?=
 =?utf-8?B?YVA1cjY3cEJyVTgwWWdNUWwyRWJiRzBiaFp3M08vVXk0eWpOL2h5dndPN3NY?=
 =?utf-8?B?Q3R2V3FDMWJqV0h1RVlrSkszM1ZUVHRydldsNlRScEIzUXh4cWwydnZLOHdO?=
 =?utf-8?B?UmtrRlNZckZ6dm5QMVNTZFphcFI4S1ZsbGx4d0hoYm10dFdYb3VYRUxqT1di?=
 =?utf-8?B?enA0TnFaRTUwM09acGZPU3VOMWFrVVYydTdaODUvS0sveWgwSS8vMVJYcENG?=
 =?utf-8?B?ekN3aTZYbE13aXFYSHRGcDRxelBSVnZTZU8wS0ZiOFBZZnBJeFF2Q3R2NGdF?=
 =?utf-8?B?d2NvZHc2ME9HSk9LRXVJcUphUUdLb3lPSHYvNURTKzNidmh0TjhYZVRoeE5N?=
 =?utf-8?B?Z0dldDYyYUdjTVdEY2tlTlJaSXdKR2p6TUpkazYwTExLbUlHUFVtbFFNcXo5?=
 =?utf-8?B?a3lQeHFTODJZVXV2c0ZJK2hWVnI4elVJNFpCSVhxZDBuSmJYQTF6Y1c1WlM3?=
 =?utf-8?B?RUpyUDgwYjBOY3lCU3RIZDRoNGN0UHhBNGJ4eDM2ZXRWMCs5MFlBZGJSc200?=
 =?utf-8?B?RmVRY3ZQaWZBWVo2V2lzRFFoYXc5T2d2L0FDaXl5MnNMNmU0Qit0RFZ0dS9D?=
 =?utf-8?B?OU1BR3hHSmQ0WHJaeUNURTBpQTVadzRhRG9MdG5jQk1wTFZjbEdXT3lKV2Qr?=
 =?utf-8?B?d2x1YzhQM1dMU3ppRmFFRVVWMngyUDlPZVJrK1FLSWZHd1ZCL2tLVzZReFBr?=
 =?utf-8?B?ZUgwQWFxNXVPazI3VENIckkxZjIxVHJ6d0h3TUR2dUwrOWpCVnFiNkMvNklW?=
 =?utf-8?B?TnBlRGZ4U0hYQlJjK25RODVqRnMxanJwMVBJZUxyc0l4ZVlrR052ZU8xWHFO?=
 =?utf-8?B?dEdBV3AwVmM1TnpYeVdtQk0yOEpQRUxhbTUyYUl2L2Ixbk1oZ2s1NkpPenpE?=
 =?utf-8?B?UTBja0tBY2NFbWJRUllqVFJMTkZxekZsN3Vic3VuUGR5RG80WTJzK0h5S3Jk?=
 =?utf-8?B?YTN3bUxxRUVDUXBNRHl3dzE5WENrc2JkQm5WQ0J2MHlWcEt6V1duSlhqeDV0?=
 =?utf-8?B?WHhSd0JXQ0xpN1p3QURCdVdySy9nVFBzRjgrY0lkU2lDUlFnUHpBM1lwYW9r?=
 =?utf-8?B?Q2Z2aVpjd1BjYVN0dlk1dnN5aTBDY1FqUFZWREZUYVhNNlp2U01vUHdZVEhG?=
 =?utf-8?B?YWlGMkVkcEgyZWdmNXBCZGhwRmtyVGgvTi9HZzkrRDVMS2J2c0JiMndoUjdB?=
 =?utf-8?B?bTlISjV6SEFUUk9wUURRc3N0T0NDanp4YVRlcHNCbVBKU0dVQURLc1U3dzE2?=
 =?utf-8?B?VG0yK2E5L1YyRndhTzBmOHkzOUlOYktwaE5IRTlrQXZMbXN1V2VnTi9CZzRW?=
 =?utf-8?B?MjQxMWcxdDg1c1E5Wlovb0lBOXNIYUlXdHVDUFBoUkEzdnpYcTlzcS84Vk4w?=
 =?utf-8?B?ZktobFRqVUJJRmYwaHRHVE9NWmliTmREdktSaWxtZXJCZEt2cjF4SUpzcS9l?=
 =?utf-8?B?WEFIdE43R1NWQ0s4RjZTSTdQWmFxcHlsd2dPLzBtSWhqZC9EeWVVOHNXc0JF?=
 =?utf-8?B?cGR6N2Z1c3FZT29sejVEc0NQYVNIZnFYbEV4V0x6R3FBWHVmTUVkYytGTEVH?=
 =?utf-8?B?QkxjYmg2dXRUSmV3bzA3WDRCNDlJa0JuMXhVaTZkaUp1Si9pcDZCaEZyK2hS?=
 =?utf-8?B?WXU3N0Q0c2Z6U2RmTXRZeVMzdGNGamp5VXBWOFpKalpyVGNZR01BNERhNkVM?=
 =?utf-8?B?NHlXcmNTSjJkZ1FmaTF0SkdsUHJpVWF5V2NNWjBBalBZeUxxbHNvbHBqMzBF?=
 =?utf-8?B?dFV2L1ZMejBxRFlKTGYyaWhHcmdWZi9vNExuZ1NWM2R1SkxuU1VONkU1dm9O?=
 =?utf-8?B?cS9PRW01OVZFYklSSU5aYUNwVDN6U05JOURlbEszS0FNRlBKSGwxc1dVMnBP?=
 =?utf-8?B?bEFjN3RWS1pVdjRMYlVPNkJITHdqUjE4cUYwZHdMZksrSkxlQXJsbWFPYmZK?=
 =?utf-8?B?SHNBbzNDQk55cnEyTFVqQmUxOENOYXorOTkxOEhyUUJQU0l5ZEFVNDVvZThs?=
 =?utf-8?B?WTl5Zm51SHdVR0NNMmNMbnR3S3lvQ1B6YVhMcFZKaW5oM05mQkhtdDlKSGxB?=
 =?utf-8?B?cnI3R0l4UTNMZGVxU2lEZGVJMmxzalFXOEhGcjhqVHBVVW0zVTFRSThldSt1?=
 =?utf-8?B?bCtjbXEzcWdMU0RTOGd6VXpJOTBMS1FtRENhY3Urckc3NFZNRlB3KzExMXVY?=
 =?utf-8?Q?jgYnRRvJ5cGclZ2B598x+y/BjmLhVSm5I0D/LVvNTe9zx?=
X-MS-Exchange-AntiSpam-MessageData-1: jhd15UOv4Jw8AL5Hg2hIqaSJJgAf17UiyUE=
X-Exchange-RoutingPolicyChecked:
	ouimyiXncygsUQmoHlsgLK0JcYtrIxOUiAFJO3FGb9yRyZo658YJUuuD3D1Dl/syMtlPGMlbWyVfWwkgBBEHz1khdmD/nR6BHGqAMD6E50Vlcgwt3tH+HA2dVUpSQyjBtk3977d/bA3hdGQ9DHSF7vgQeisybm5dDh9HXLRtPl8DuNpdodmDyin6ivkOb9gNEUO9mRYOHakNlFH1591f5wxTEBD8Cfy2RZ/cGSaUGnZOZ7PQhpAaQRSbCZFnjc9ssxKNzX+8U62/qvAd8l8ZEAq+KFhoQnM/wP+uTxBj5u+4Idf3f+kelqZ4nu0WVrRKeHsPBNcV31wQM0frFP8Y7w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Hb0CjEmBCcL14Xr5/el1+y/8Pkx2dK8ui3Tqw4n3GdnjfUk2EVvzscaofwkLTAJs1uMlCNP2uAIJals8kcbNbAGumiu4V5yKKkgbclslFUa6CyaeLnLztII9qVLbjgpytjVbeVd4WFAy5y5zxSldtmi+/sOFJYx1in0nxXLRZc82DQw/JNK27bKcxMapkEy98IkZPIb2ze/YBzRsX74B2SeNogBvGmW6aI0xLtI8uOijC9VLrdTwknalh+c3Liy0tdwgnyJvBR9eCviadMD+ON1BwIJcMHTnvreOGYiZbyN3SHxuebox6NZKdmbO9+HNR+TY2AN3iJg5Np2vPB6nneH0k9HF2eHBOZR/zFHLZnmXYofzj+0BZHtdZiVQoBeCi7iQzP/oRM9t55nT3IdhgIQtco9Z0t8XUR2cHYGwghUsyu7zCBZgX1AMgxhVhl6VYUuj0O8GandlIh6D/CGbjuf5uiRlJIff0hN9UMzOa72Rj8jSvvTJq5Luz7StUaUE+3BXKm0k2Nyk7n50Jgy0jEJoL7uGByUTOZVmO0JVefTlJluO6VaJuVR9MJPSJYg7oV9pcJRx5Uxqtby28NGjyJf7wChdj6AE+uROIal5AMgC8Okg94wqF4EfKEzDFmdu
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 865c100d-4c88-4388-c3eb-08df4eeacd10
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:04:08.2240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sPQWvIvTiMdtAvXZGvvDB2ppuOiAxTRZDS5iB8x5npqIZ8yp5Cc1MX36VEwW5z2PFOLIf5bzwXpmQ6SHIlsqu22+Z2/+t8GU8orDSKH9kJk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR04MB9458

On 30.11.26 12:07, Miroslav Cimerman wrote:
> Hi Johannes,
> 
> thanks. Sashiko pointed out another case: a block group removed before
> unmount. I have a v3 prepared that adds a hunk to 2/3 that waits for
> the work in btrfs_remove_block_group(). 1/3 and 3/3 stay unchanged.
> 
> Sashiko's review of 3/3 also found an older bug in the zoned allocator.
> I have a separate patch ready for it and will send it first, since 3/3
> relies on it.
> 
> Can I keep your Reviewed-by on 2/3 with the new hunk?
> 
> Miroslav

Yes, I haven't had time to look into 3/3 yet, sorry. But 1 & 2 look good 
to me.
