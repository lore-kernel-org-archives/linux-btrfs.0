Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210789;
	b=VVVITAAJdrOS9Em0A860pySzaRlNeemqtKbLZj5Yfj3ii69DSP8GORsArBSWeMinRcIL
	 C0O4VaZJ1d1HFfsv5nZeGdbXyD0S0MAs4tuhKiubIctHIstfVu0JnuhuqkrNPo6AMyUYu
	 p/XWd2j3DquAXiot85sYwD4NGqlXtp1L5J18vemI08w/RunDwl8oJ70VtH18X6DUjjoMY
	 1T0WEdnCBgvNOduZ7eTyFxtqfXOZhqxsUnD+5gDOjcm+Cx1ex73wet9RWxA79hYkWtz3p
	 OqPu2nptGpOZ0VgDyXoVH+8N3xsjUaUKQsqCLgEWf65cWEe4GUmNm1zxdTTnagAGSUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210789;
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
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eytVgoxouSeNdZB/OY9nqaNbJ32eOV2hXRqZUhSZhdI=;
	b=n6hE6H9YVaDax0TFvie3ReOepKhVSk0Z2iZizQlueiCWqmsfhbDQR1XgoswS2iNYh2NE
	 N4UuDQ/IzDgmTq8aqkdfvNUr74wy7q6dlk8jYg/1VkgbeyYAcfQVEpOmZMx5v+sSCOv52
	 g0siPxHoqKf8gopZ36Qtu5Ee5M0IjR6EQLGfIcHfuhMs8yCe1jKUpZ1Nqu9yCgGHMS/AX
	 m0VVZKzYWSWRBfD/JO41AfpL9ngjBuBr2+crnOimxOBMUUeFHt5AlSiLurImEerECjHfk
	 PJwQcaopy6q6kKNQ2sXCTg9SU6mH5SMJ0Be6rRpY2iLWWuM0bCiBRIyw3KPKhfKSKFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QzvYQjsk;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IE62N4rN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73E4606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QzvYQjsk;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IE62N4rN
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796210788; x=1827746788;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=4+UC7xM3tvY+ZFzdhHYBQ0ZCl1Vyz0GCHOcZtzJ30Fo=;
  b=QzvYQjskEhTVRl8vOF+Hhjj96FcO+WoLGHp3/gJA6sajN02FC6C3x6sm
   z/SeShkAAas5ulW+kgnU31mkRERmNdCf2QpNzv0EIjouJKurZgjQRCHQe
   3t0xbM78a5poXJGx5mf5PMsxORuIihaKP1k7Jc4OJAKTminLcYPHSX9R/
   DRV8fDy1T21IzpbNVhtiv6z4i0+TikG8Q5HlicvgWn2Miar9iLN1yiyZ0
   VHYp0kejLktfkqlAm6eWIF3cHPTZh3gm2JD867WihOEVJAwr1ETHMYv/x
   /x0unBsn6MW4zmopdhJDkSoE2yRyShx96iAZs9VXa+6TGV4Io8C7HooiW
   w==;
X-CSE-ConnectionGUID: wlf6B0I7Q12e28xzXmI8jQ==
X-CSE-MsgGUID: qeBR7/tsTNGLi2lIqs8hMw==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="162232290"
Received: from mail-southcentralusazon11012054.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.54])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 19:26:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hz3/teuReDodk891/T1FiMeggFkhw4y1f85QwtGI9WoJbrFU6eh8zIymbnN1dK5hUEv4uppr4AFNesFkHKeu2JkM/cNHCErxTgpLu01cYZCyDcJ2HSQKoQXkA8V+zsi9f28jOoBJ0IqczKwIAFMeCK1Xj6g/3S0oiEa/1/nslEfiq90JO2YcUBeVVdrEhy2fGUG+GI1mf2tMWgE1KFYKCgyntgXk90lrFxuNhU6myiF7YY0eMal97ppvSQiFiL8Lct1rQGdjLBfNIJbSX1gIEtjr4GlbPsmN1xp3+gheKVn58dlBrkOVc5IrJR/DBJVngsoh+ZuNPtX1O/So9rXkew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eytVgoxouSeNdZB/OY9nqaNbJ32eOV2hXRqZUhSZhdI=;
 b=xWe97jPCem616J9gkxpkeWgE5BZN8MzajynRuF1Uqp0NIFH8+/1XtiyQLuS0d6yb2iUTXBIyWQ2+383zd8vEtgCHo5rYpNUKCEUsl7K8UcqRBXOZSQZyywYSO4xys6gM3RMPOVmsgpQDA0u8z4h2lMzEg6828PRHFJ+yi7mj8Cl5FM2YLYufhhnpeBvQoKE8UJ9uNXWFXTLguDjSFN7nqdHF97otJXvfbIjN7j0Qvtdt0e1wUp6oWxiWdvGKeccBDLzPcPzXekkvvbAanIThEiJ7yYW3oG75R8d2JKIwfvtxSx2iNe1Rng1n045yIfAvLd9QbgyN6EpbhXvocD8lDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eytVgoxouSeNdZB/OY9nqaNbJ32eOV2hXRqZUhSZhdI=;
 b=IE62N4rNDMZJkf8KrfpkODh0AAmDlqpsPgzI8i5Q/mk3MQs41y+5DG3I0zbE3npkmowSJfZ9JpH/13jxLrkjKx+UgtpGtjdWrE9LspLRKbmsKg0RZIYON5zGc8dlnNPM6/EyAM4NhO4UT1bebl2BB2KAIKyDUNWIj7lhFdncgtg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS0PR04MB993578.namprd04.prod.outlook.com (2603:10b6:8:42e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 11:26:26 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:26:26 +0000
Message-ID: <bf71dd1e-1d50-4ca7-ac2a-0bb240db8a5d@wdc.com>
Date: Wed, 2 Dec 2026 12:26:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] btrfs: zoned: serialize zone finishing per block
 group
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1795600611.git.zhudongjiang@fygo.io>
 <d570243c5583a97474731adb2a2035fe647abb57.1795600611.git.zhudongjiang@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <d570243c5583a97474731adb2a2035fe647abb57.1795600611.git.zhudongjiang@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0163.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::17) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DS0PR04MB993578:EE_
X-MS-Office365-Filtering-Correlation-Id: 15ceff1d-9e72-42c1-fe1a-08df50671a07
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|10067099003|56012099006|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	UGVlPgf2jKfnSI85kpB6gJSnn19RkzDSGDBKdp4B7tHta/JxL+dsxhJYqZComn6AWy6VSycQQZtilEMHtvyGp5gbHXAAVbM00GBUkGMjwL3T83VW63TraRsB8S+NduXf2HT5w7s2wfN739S4e6SjmLenENM1sZR1glNPFBs2BvNpSPb4U6XRtzty7wlPj+spT3GROmeLnoytxbNpMgx6ZTjEaQMKZgmgYo0VOdgxJpdnAuwv11XMblLhSqgFxF1HUGejEipCg/X+MRz1QfnLkSdxdi1sts+iYJQTD0mWq9bUF/OpfV7fB0csujF/7DAXhRy7yRh7sJgWPkG1texDz2VxITC/+F2vfhN+g4ifIPPUk5QUnoRCG8ENcZ2JEIp3GkvzJOdjyqmr0dq1wP8zmZkQ4tKOwJ5vWMrMrtVjTVTDWiBZZYrRDdA2Lbhwm2v/cQ2pqOdM2wpsKVeRNh6VYDVRQem2YV3pBJAaRi1NAfyWX12Hk+LraRV/gRQ7JRepJmnI/6v9bQNSBLcP1RYzIY8HYxtf8zjKOnnjIxonDZ4Q+X3yN9lcPhqh54YvJt7DG2h/v5Fh8FT011eT8ROTRfddF+Mdt5ynwZAZTE/w5tUwlpXFuMZwjAqUK3Cfc957dwiejNALEIF3r/M2n9JGh0GyHqpBuE7KEpbRcVLLQU0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MXZhZjkweUxKM2RtMmlXdTdrMWNnbTRWbHJWODBKN3NjU2lhbEEzVlVEVjZh?=
 =?utf-8?B?blpzUlEveFV1cVZ3NVpVVU9VRHl1TkJrOWcvVGRTVjdNWGJYenFrWUwvZ0hj?=
 =?utf-8?B?UHkzcWgyU2hiRHFNUEtkb3ZRVkRWc2QxTUVTQkJCYzBmZjd2S3llRmZ1cmEz?=
 =?utf-8?B?QS9DM2V3VUYxM3VNZ2RFQ2lRWFRHUGc4elhqNTBpOFFpSUpqNVQxTHIwak9C?=
 =?utf-8?B?amtmMjJ5dnl5cHdqczJBUzF6OGIvbjRjSndoL0lkUVdKQ08xYjNRYUVFL3h5?=
 =?utf-8?B?OTgvUWtxNkxtZU5DRkoxT0RhdXl0S0dpY2Q1MUJaTWFreC9zNGFRL2FlT0Q3?=
 =?utf-8?B?TEVCSGc4cGkvWGVnT0ExUitvQllVVnVPenRqcUVVNElyMVN6LzdrYUZMeHdJ?=
 =?utf-8?B?bmhVYkFlTzFTS3AyMHpha3lLTGV3RmJhZ1hHdWp0dGcreFVnUjgvTzFIU05n?=
 =?utf-8?B?WXpjeVF1Z2haVGZuTTQvMmI1YVNqc0xZbEFib0UwbmttSXA3THRtZ25JOTVo?=
 =?utf-8?B?bnYzeXZFQ3hSa2h6azhtKzU3a1NOYzZnMTFkTS9OWTNvRldxT3VZdklVVEhL?=
 =?utf-8?B?S1RGUHZ0cU03UmpIVmFaVkRQVk5nZk04dHpSTFlXNHpRMGFJYWVEaWsrWDQ5?=
 =?utf-8?B?MmZLV2QvbGd6eUJhZnRhY2lQMCtGWnEzTmZDdnV5UWliRXJ5UGpMenRwbHVZ?=
 =?utf-8?B?cGwyNUJuc0ZyWWlYMjJDTXVrWmY5dnAwVmZDZy9mOThkYnpjbXlzN1VJNVpD?=
 =?utf-8?B?OWV4eXJ5OVpUTE9HU1hHRFQwM1N3VVB5VjN1cm5SUXU5RmV2R1V4ZlMwMzRS?=
 =?utf-8?B?Nks1RTVJWUlLRUlldE5WYTdsM1dTUW9jdmJ4enIySSt2OW1WaWgxMEYwL2hT?=
 =?utf-8?B?aDkxSitiMGduMWdRS29Rd2hhZ211T1NaVmZzeVA4SzhmOWlxUWhkK2lhcU5X?=
 =?utf-8?B?TTErUlZ1UmZ5RkMrbHBHclBxZTY3bm9PQ0pJM2M3WDNPbzVISERUNnNvakVW?=
 =?utf-8?B?WVFCYkRLaFRTbndScGltN2lyVWF4UlhmNkdMNVFqWjh4ZUVSQUlCSGdBNGFa?=
 =?utf-8?B?dEpJZlQ4MHVkZWFjMWw0bDBxT3J6SXFpaDUwT0wvbW1xa01VS212WU55d3Rp?=
 =?utf-8?B?RkNObnhIa1Q0RHkzck9GQVhNWktZYUE3Z0gwQ2hFSjZPOHNXbGIvUC9CNUlL?=
 =?utf-8?B?MHo2d1BaeURXeTJOM2ZyYzN0TktMSWd4RSszQW05b0c4TjM0eXV2Y3l5RE9G?=
 =?utf-8?B?QjV0cTJpKytsVktrWStSY1g1bm5LTU44RkdxSGhtdldKSC9QRjUxUnYyMFBt?=
 =?utf-8?B?TWtBTUZWaUp1dVFicFBvb3o0R0oxQXNrUERaU0ExWHF0YjI2WTVFVUFuK3lz?=
 =?utf-8?B?U1FSTTZDaG84M09LV2sza0hLbkpra2tUVzZvZDhPaWZadEJJNGszZ1JrbmNV?=
 =?utf-8?B?bEpoeDJ4S21NY0JsQ1F2T2JENWRpbFlaSFhSbytTcnZXbi9NSTZJN3ZwVmR0?=
 =?utf-8?B?RmUzSVdrVXhFcFRFR0s1cHVhV3d6T0o4Z3FBR3doeVNiSXJHVWh4bmpnVHgv?=
 =?utf-8?B?am8vUGk3ZGJ0ZGlHT0RveU1jOFVBQy9wdWFkOFBnSHR6THMzZTlwaEszM2ZB?=
 =?utf-8?B?UWhrT20xblZmeGZkeVBlSGlGb2hTWVhGNnV6VENFcVE5eE9QSmFoOHB0N3Jo?=
 =?utf-8?B?WXRlTjZYOGJrZWJlK2NhMmZsaUtVdU1IVnRFNlF1UTYzbWJ6WGdFM2tYUjAy?=
 =?utf-8?B?NXNORzkzMWgvWEI5VUpicVk4eG5ERWVZZEMrTFZQdnI0cXJlWGhLNWtFclZY?=
 =?utf-8?B?V1l3MThTWTVBN3hvY3diRG10eThaZ3B0ckh6d1QrNE1ZVFdhaHBQOC84OWk3?=
 =?utf-8?B?cnQ3WHFvdW5PS0VBc0ZJY25GcnFudTVNUzhjclEyN2d1cTc0cGhJY3JXQjJK?=
 =?utf-8?B?Z3gzdUE2cXBtSmZtMFBUZXo1UjlJcC9zMUZUbEFzL2RMeUFZS05FSlIydUEy?=
 =?utf-8?B?U1ltRVE2MG1yMnBvM1ZSMHBnU1I1Ujc1bDdnNnJmK0gxT2xZSlRqUm5RVVFZ?=
 =?utf-8?B?b3M4WmhqazYwVEgxSG51N1FTcjdXK0tGL0RENXUySTFEblZJcHRXWFVPNVdw?=
 =?utf-8?B?QVY1dE11N0tPaTZFM2VjNFpmTTQ1azFiOTkvOVIyRGFZUlpPTWFGOXk0Q0RC?=
 =?utf-8?B?Y3UxeW0vL3pTZFFPc1d1a0ZHRDF4bzljY2I4R2dsb1c5VHBtT3lFYlQrTzVi?=
 =?utf-8?B?cmVRN3R1QmE0UzgwL1RnQVNVQ3A0NmdadFNzMFV4bXVPYnhoenR4dWppME54?=
 =?utf-8?B?Y1pqUGc2b2UvM0VRVzNBNTV2QWN6ZStRK2k3aWsrZmx1RmNXa2s3bEdISEdF?=
 =?utf-8?Q?7foKY1eQpUJKlOqw=3D?=
X-Exchange-RoutingPolicyChecked:
	Qfvn5Wgt0toPGUW0+cSqG+XpkBooF3azeHjrTkwVuKIcd3uuA8o3flvtt3qCOOmpO8yUc3+G2Vx9PPqIYmUOmEJcFJupvI2P+txnJ6YBv0uTTH0tn7GLXnGwR2JkMMuLuLMK4VhFhPlr3DPEXbxTpV8Kmyz68GKHOwjTM905aWAZBhtiPsVxBQgpn/J/3gRcpY4HcpbH/j7h+/1sTupG8xdNppGewLdy9KCkwlitIl/lsuUI4BDbCKtmytP536n/Q7sG0i6PVuTCC8uMeYiTbhQ5uIaBrXZqVpfz1mT2qCXY2lK0ASr8P00xZRRtavmmU1LEG20Vq+JqZ0C6Bl4yCA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZmuuCbMDOpXFk/dDogdCP8UOIZwJYdlHf2Di+08OG53oBwBpL0AkiKb8kmx4yq0eT4EpMv6nHsU85Ncyon8yA/gXtb/bL25tmon8eonF+kjcblkRL9iwP/hhZZ/WUFoWywlS1KPYzolr+R5nH+qnZGx0qIJdVMhH7QgoCPlLzy/Lmkqfcf7jWZgSZ7tzsPIPK5P/kKcECtyHRi0Mtosh5xf6Flq9WVedu3ABvMxUvYMWSUipD/3q+jRHcQ0xZmJDa6SjT72MraNpCFVv72cNFUbGC58T1vvDfOqFa6/gszoFTVwiqCDN+LqRBGzA1dPvHfOMUqrKoonUG0aNmcYdIHxH1eUyDpVHc1HNpm9VxtinzapDjClTxJoDkHxo7tQ6J3p0j1xOLZpBPtGySqfSWxFv2B+ESkWOjv6sxbj22/mtVs/HGTHsv/KUQZW2CmlUXazvE+cszGVrhAaMsEwt5ZEwuu0B+PKl/TR3D0jFNtRWOnyoh+QzGSHLsZnUHM5idlmgfh+q910c1r9RT0GyANywnBP8qBJ6cTf2He3S77kxYAY8fCiSLBfS0Uyw1DKMl91YneWpSLROnfmdggIg/Al+Sbg0J66t4qN1sT1fzzm27DztmN8HdVy0HjoAp5pY
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15ceff1d-9e72-42c1-fe1a-08df50671a07
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:26:25.9438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 045XkR8ZtvuIMMaslUt07WhLpq8hm0HxaR6JZGr00eEGGtPt78bQndTiHzmjQaYdRjr+2TEVRGH9xl2nY4JZpXD787tByhXpgaaOaGPeiP0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR04MB993578

On 25.11.26 11:21, Dongjiang Zhu wrote:
> On an HC620 with max_active_zones=128, buffered writes occupied all 128
> active-zone slots. A metadata-heavy create/delete workload followed by
> sync then forced a metadata block group switch.
> 
> A kernel with additional zone finish tracing reported:
> 
>    zoned-debug: finish clear-runtime bg=140928614400 caller=btrfs_zone_finish_endio_workfn comm=kworker/u8:7
>    zoned-debug: finish early-inactive bg=140928614400 caller=btrfs_check_meta_write_pointer comm=sync
>    zoned-debug: pivot finish ret=0 old_bg=140928614400 new_bg=339839287296
>    zoned-debug: activate fail slot bg=339839287296 type=metadata left=0 max_active=128 comm=sync
>    zoned-debug: finish zone-mgmt bg=140928614400 ret=0 left=0 caller=btrfs_zone_finish_endio_workfn comm=kworker/u8:7
>    BTRFS error (device sdb): error while writing out transaction: -EAGAIN
>    BTRFS error (device sdb state A): Transaction 67 aborted (-EAGAIN)
>    BTRFS info (device sdb state EA): forced readonly
>    zoned-debug: clear-active dev=/dev/sdb pos=140928614400 left=1 max_active=128
> 
> The transaction was aborted before the old block group returned its
> active-zone slot, forcing the filesystem read-only.
> 
> This happens because do_zone_finish() clears
> BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE before issuing the zone finish operation.
> This allows the following interleaving:
> 
>    Thread A, endio worker              Thread B, transaction writeback
> 
>    clear ZONE_IS_ACTIVE
>    call_zone_finish(old)
>                                          observe old as inactive
>                                          return from do_zone_finish(old)
>                                          activate(new)
>                                          fail with left == 0
>    clear the device active bit
>    increment active_zones_left
> 
> Thread B treats the cleared active bit as a completed finish, although
> thread A has not yet returned the active-zone slot.
> 
> Add ZONE_FINISHING to serialize finishers per block group. Keep
> ZONE_IS_ACTIVE set until the device operations and active-list cleanup
> are complete, then wake waiting finishers. Release any temporary
> read-only reference acquired by a waiting caller.
> 
> Assisted-by: LLM
> Tested-by: Jochen Philipp <a2jphilipp@gmail.com>
> Signed-off-by: Dongjiang Zhu <zhudongjiang@fygo.io>
This is partially already covered in for-next with: "btrfs: zoned: don't 
wait for a zone finish after a filesystem error".
