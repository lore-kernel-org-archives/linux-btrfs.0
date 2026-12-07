Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646788;
	b=nNkq0NiSIpiZxF26nIj5/ihKuCD6OEyBza9XDvr6y0Zu+8XBpAN6tML0PljvHsUo3clG
	 syTBQTi4zvBMOS7KHReaelIVwca9Y9BWR3Ief7Ew1+hmnWuDdCUgNs8C0JbACzgpmRl+S
	 Fgi9N+wB7YmgGAgWepL9LepoO4ovXynNWFLDn+ZaYkCX/qIndoQ/NbQetny/aSV8f6bG+
	 Pok2Uhm0vz8gJDz3SzKELDtsp/T8C4IvG8WPTH9Cwq6nT0mnz8jqjopVI8TQJPrB033vq
	 pEY2rN6phZKIzTOqBuzVI3ue1u0sq6JlMf+SdoUI4p7lJOl6nQ9XJ0JNLYCtAQGPgpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646788;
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
	bh=/jpOhRPPylrgqAjuxDq4v1jeea4RXev1M0VYRZxrRVI=;
	b=pqBEF8Qh2TUUhZgro8PtHi5/BhCkWB78Y/GdKH3CAGgi4tXHLfM7wHrHuofwWMCT+3Q1
	 QHECw/SESKvqKnMDS/eorImlA2VfNJysJpq60XYRW93pqldJPaljaue8WqqPSeXuA+teL
	 QIeP1I6xbzNKKfsOIhYIuR8cBU5rmSAMnQp2ZMHSWvGAjoHcUKSLh/YOhcuJkk2A6iSNW
	 7hlZP0h+4fM93ondlYySLyVEqU2NdngJ++DwdOUguCCw/by7pm6tbdnwiWuViyJWLwgK+
	 3rkHQ439fUUasLjug9sEojX8auA8SodQK4Z215o67kzS0b5rSdMVGAwuZIchK56fezw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Ic9GHuZU;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Y9BWhIbf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CF4606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Ic9GHuZU;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Y9BWhIbf
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796646788; x=1828182788;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kVRuM8bWN48/03zOnPiLm6n6pZYaYlWqXeoQZDihhek=;
  b=Ic9GHuZUZAks8rVMllsfQO4oJ8S94zFAQYzbtoGw7GFmZvUbcoPwCU4B
   c7WISXRkxxdsbe1FyLy3LlKD3gu3f2Pg/Taxn4pXarwOKkBBXM3KBD71u
   X+j4ZH8mILMKZKwm4pKdhrqbVh4+P0DWqGUQhMv938Mao4KaRETv6YMH9
   qUlAn/YCbRvaPTIW1KXpq0i+6MHUxYjh4tim6MvJr/XvwvhGQ9+PU9KIm
   CiB3cD7h/F2qa8x9i8KI+apAivM4uWN5burTaVjaMH3RGF0kmR3uT5A2M
   M6Mw9qHIxGdC75fK+MTDPQ+pTeWBzcwySlIOZYEPLn2fqs+CYfxX9nPqB
   w==;
X-CSE-ConnectionGUID: IzI6UjLtQt2ZhF6YPbrafQ==
X-CSE-MsgGUID: sM4DaswvTjWNcbWFbLiL8w==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="162647035"
Received: from mail-westusazon11010041.outbound.protection.outlook.com (HELO BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.41])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 20:33:07 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qfG8eskykpJK+awInxdq0w5/EbCpRcELgQcwyML4OcWsYLOIPioT43jIhLEc7tnsZzDEvuo0z+WDwkYh4StqLZ36FJF2k//TXQcy5+xFJRA3ak0gcXiAVBI8xtQ5Ny+YQ6bnlnf5gkyWgCiV0GsqShcGJXmSJnAYd8G3lFQpZ4UUSo+GsCm8mYdTmi/IfRlpx6ZF2qsww9DjRdoVdg2mOzOxMwQ0ljrsLYphkPs+W3McRrl5XI63ix5blwxHPrQ/qgQ1JVTVi9U9yQTzw5TwvJjlv9STXo0CwXo9rYnIS27YLIc7V6cYbXwEODc2q2TTSoRW1ybr6XCNF93guJysaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/jpOhRPPylrgqAjuxDq4v1jeea4RXev1M0VYRZxrRVI=;
 b=Kmd7M+zHSShJtmnoicJ/qWqsrGI/9u53uT4y2oC2tNCoBnSkkjc5iCMHO7CFx+B0ZEzv5fZfLIIzW1kO8njOTCoHSoqZs3sZD/CkwZtgT2B4ha7hHFHzBiT1Z75ExT4XWy8c60BqViXYwF38Ec36UrCizcN5Qo0pysZhOnslzn0Xf+0zATzSVbz8CWVad1/OTck+8aw4F1gZ8bmiqdl71LIjPQcSF2SyYFvJRiQ8JSaf9lekVj2sOjX2Y5ahqqdbmwizMgniJhbazMq6+SOZt5B1FYlLxrGnve8Y1gkAIg6ryBysxU598O5An8wLAar3FvxQF/PXiirwN42VdI6HfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/jpOhRPPylrgqAjuxDq4v1jeea4RXev1M0VYRZxrRVI=;
 b=Y9BWhIbfOd1/YraGaj3n4T4hZDFwlkEKvf8SWle+l3+pdwoLbY8uaRZ/w8QKV6xcQNTMLET1RtvwrPra0EfUu24p63LfSUzBcZOd86pRTKE0zhz5lIF5n/N24pv6bVDawd4zSTxslGVYPiyf6FtlgRymA7wkV4eqXiTUsTdnHrg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CH5PR04MB9524.namprd04.prod.outlook.com (2603:10b6:610:20e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:05 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:05 +0000
Message-ID: <94a68c00-49c0-4ba1-82a9-bd49dc99c608@wdc.com>
Date: Mon, 7 Dec 2026 13:33:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] btrfs: zoned: fix activation deadlock and zone
 finishing race
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1796287795.git.zhudongjiang@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <cover.1796287795.git.zhudongjiang@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0340.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::19) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CH5PR04MB9524:EE_
X-MS-Office365-Filtering-Correlation-Id: df1b0208-9dd4-4b69-7d6f-08df545e3da2
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|19092799006|23010399003|366016|1800799024|11063799006|261009223027099003|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5vzwKjCoik/vxXPYHz9+6hz+sVHv+ZUNvXxW36CMCDrGzga1IdFraL2tSN80gVg8/6VFO0Ucx0rJ4tmEu+9pP2WJfbsAV3zXnsW6/pzDikKpHhxLwJ2WB8siehHyEiXbFbKvQHRFdklidVhn7+aIsHGTAdMxllsBirQWtSBqeZQXGSy0bpqiZsc8TNPCRpEGvjiGa+srmUY6vsI/rFgWepcVsjtXx7MvjNgysjB7gOkpZxNs7hsHE4RazOhoXKvNqdEJ+/kF9QnA/PzQ/09FEAguK0w4c9tcdhe2bp6bmHTITgeua/zFbG+NMYCDcwBu81uo8EJFvzTyeVEQ3cuVjl8cMWuxlODWGdlbhj9W1OEjmopBZNeoMX/SJhYZMyTzY4S7VIcbpyHMlR+xn3KZf0fQ7hvu0hHly8Z0xr24FF6Y+fWgP1f0JwHxXUsVjXN0Y6tQO6PNMtpx/6SX7ZOvGMjmVLUn04BE8mFbuJY25wImcpcANWCxi/pP6EN4pFXoXwd3sp7dfDknUOfjC310X3hbALTHqbM//gD0Y5cN4hMY+Ot+qEWspC+K4dBYqYvqqakmYVNQ4dXqgP0aeQ7xiDcu5wpo1JbIYaytTC9LaXJfUnD2KnkEtaHT3+eGs3el
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1ZGWXUyMWJ3Mi9YSmFDS1N4UytDbW9sNFFaVWthdytzblRqSGNGeUVxVzVR?=
 =?utf-8?B?K2pzbGgxQU9pZDVpbjBnSGZSK25QL2VzbEVZZWJuZ0VOUGVVMmlVM1ZiMzBh?=
 =?utf-8?B?SkxObXIwaHl1d242emZrMzdwNmE1T2RkSUhvVExFVGpMZEphQm54ZVNTczZW?=
 =?utf-8?B?YzdBWk9uK3hEWGg5TjFISGNLY1YzY0FEdHFScnJYR1BkNk1WK0FhRVFxWHc4?=
 =?utf-8?B?UWJaUW1rZnNrbWNnWlQ0VTFaR2pCTExMUXNGM3lDdzd5Q1crYm5wN2d2enJE?=
 =?utf-8?B?M2ZZVDM1ZVBjTjZ4UHBPR2N1TGZmZDJYdG1lelRlZVk5Rk8zNis2eTUram5L?=
 =?utf-8?B?YjlROS9GSkw3VnlnSks2UkxyUDFnYTIzQTdNMnQzUC9DV1J0TEllZGloNWFV?=
 =?utf-8?B?Tm1Ya2NYTEtaNW5OeXFCM25VRHFnS0xCaTVEd0dxNnBOR2lhdnNtOXhzZUdG?=
 =?utf-8?B?SGxnNmdPV05ZMi9XN0dKL3ZnbFNFeXM3c3luV1JiYksyVFh5MkJHd1U1Y25W?=
 =?utf-8?B?SmJJOUhpTnV0NmNJc2w2KzFheFJKOXpvVGN4bFBhZnpFM0FyVjA3SE1ONUZM?=
 =?utf-8?B?WWM5a1hoc1JoOE5wTFlHclo2TDA3eDVYdVNGMDNqL2VERkw1WEdnWFFjZnBo?=
 =?utf-8?B?UW0rUE1xKzBnVlF2MXBTY2QxbCtSVFZlV2JPUXVvRUgrK0pzUk9NWVRta0dn?=
 =?utf-8?B?dzBWNDlTS1JhNzdEMkFQY2VOTG4wZjBJMExEeW01Z3JTZnVxdk1qRWRSQVJ1?=
 =?utf-8?B?c0NianJUWXU1ZWY0Ui80cW9RblQrN0xIb0RSeG9HTVlxdGhhbS9pSHZiZFhH?=
 =?utf-8?B?WlgzNitQNFF3QmNWTi9RV0lzL0J2aW15WWNYVFQ5c0JFaUpLWEZNR0ZrY0RI?=
 =?utf-8?B?V2NnVkxBSnBURnFDTGRxT0c0a2F3bFc3U2xzY1M1bi9KRy9NTVlMaDJTSG9i?=
 =?utf-8?B?L1R5VTJBZlN1RFE4SDlwTnAvNnU2c3ozZ2ttN1padVBiUEZ5UXc4cHo4OFMz?=
 =?utf-8?B?RUVIUlpGRHRhS1BIRmhoSm1FWmRGWUkvUy8vclJ1L05YTVA3Rml0WFN2dFdZ?=
 =?utf-8?B?QXVqM0RhNUFXTDFUaEtTQ1dTclFSYXZCemp4aUlRaUFXUnRqYkQyY0FONTkw?=
 =?utf-8?B?UVl3WmZ4Z1J5cmxGYitsYk5zMmt0L1k5Tzk1Z2ZvZDBiOHA4WlZjVnVySWFu?=
 =?utf-8?B?ZXk5M2dObEhBLzgzbVdxSExidlp5UDY5N05WblQwT2VNUTljRjRmbmVDOFZs?=
 =?utf-8?B?c3JxMVpJb0VVL3FoQmhWb1U2M2U0MlNRb240bURzbjBJSEF5RVFyM3ZrQzZ5?=
 =?utf-8?B?dFJ4YWdHVUFMbklIaXNmeVhXMUR1M2NZZXpuYW52QlBPUVgwNXlZRkhjUlQz?=
 =?utf-8?B?VmpZWjhGQU5EYzdZVDNBZW1wM0pNQXU5VkRPT285T1pBZVJ3cHpBYkdCcFA2?=
 =?utf-8?B?OXFKTC9HYng0eUphYU5NbGNnRDJKZUR5NURuSVc3OEZzUGpabmtXYzZxVVlD?=
 =?utf-8?B?VUlrNHdiUVZGRFpsN01hVy9FSTcyaEdCQnhtZnRocU1idWlqVnJ6WnRRUHdY?=
 =?utf-8?B?Q2IxeXNlRVlLcWxnekpVZXp3MWhzNm5ZdlF4bHppYnlhMkI1Y1VlN3QyZlpO?=
 =?utf-8?B?MXN6dzkrYkdQZnNpdzVmS3RiblB0NjRUUWlTVkxaVFVnNXZzeG9VRHBKNDAv?=
 =?utf-8?B?YnRRckhvY2tQUXdnKy9LNVN1U1RxU2Fjd0RkWENZa2Vna3ZyQmdvY1EyZ2dy?=
 =?utf-8?B?dkFYWVorS3VtNDIxWk5uR0hJbUhHQTZwZk4ybHlHb1hrdjBqV0graGtpY2Ro?=
 =?utf-8?B?dUVxQ2ErWlh0QlYrbUxBS3J5T3RMVzMwNVVxNUtmR2Nmd01SM0ZUOGNQTGIy?=
 =?utf-8?B?UWp5UWczeURqRHpwMGdxVU53aUFRRWViTmplWDcweWswMVdUSFdreG1BMmVU?=
 =?utf-8?B?MFRZSjJKVUllU2djVjhldnVmMUQ4ZkpmUmxEbGQxeGJoSUVjS205dHM1blQ1?=
 =?utf-8?B?bEpMTGV1WnFIV2pmYnV2dGFjTWhjdnAxdkp4ajBLV0h3MWllaHNQRlNIYkdN?=
 =?utf-8?B?U1V4bklOQ3V0K0M3dDhZZDNzVmJnaEVBNkZ3Q1FYQy92NWNLM2pEWFhSV3Fy?=
 =?utf-8?B?Wlh6Snp3MVJTMzZZYzUvWkZuWUtKWUhueVNsQ0RaTDZwaUNGMWxmQ3FvVlNh?=
 =?utf-8?B?V2pabmcyM0YyUlRIVnJUUjI5M0lNOENHZVNWcTRVZzJUQmVaeFR2bGVJNGtM?=
 =?utf-8?B?blowMVMzZldNR1RDZGRFSThIaFNjZXMxR0RvQ0YySWxSTHR1cDVleXBNbTdw?=
 =?utf-8?B?NHVmczFzOHh0VTBVWmdPOCt1MTBlS3E0ZnpYd0NEUGNLR050NUN6YnZrVjlB?=
 =?utf-8?Q?ry1qAGIrbAmoATEuOyNj/N1RXvMCLisALUDEghUy2axC/?=
X-MS-Exchange-AntiSpam-MessageData-1: ZtNXhiXxaXpilbspvV+7ncVyNr1m2LHudQs=
X-Exchange-RoutingPolicyChecked:
	UhRUHfdSqr71nQX5xk2oUmRz81cRBI18lMV4MFdLavcbvR8Bk3RJXkEcU43ToGbNuBicz9nwUfbVvwV01ytcJmtxlpMO8EpcebSYDKFdA+aWbuvLewgNk+mfZmk+DKbAuLeHllFKOEKPiLrGZMj7IF/POTfVzJhWdu+6si3lI5vnciKhJg+emfD1vW2uS6H/KghK4d548M0ZKAaZBmg9HyJ/x4wm6Gxit+insChPruyjuVp3Yz9s+ugNmvTimVvCpU0/hTWNuFBVunvytPriCmgNTaE4Zo72QEKDygDPOHvv7hif93pl9kTvyJppK4rBzirBr2V0O5uPRu7XosgxMg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	7kmtO7qHy88eKcK8gJPcys0M7Q/fZ9VXlh0geY8tIHpKXtBryTDXjqh7oEYVs3+tXXFYaeQu4MplgkLlHZT83f1u0dVAhX66/rgnIY86yK9TPiodboKHJ2b1+Jajqbv/hZJoQ9fOzqJvMWKAe+NPy7e3CEPgWnANCkaokaanRCVFy4XgE0VUaqwfQePB+uwMAP81KWZk3dmqLL3YnpE1D14wguBanS+4ZPrkCBJxqO/AFUvgO3FezcEIpp4dESkla6k6VDrXuZ5Y5/h4bc69rfJ9oNrqFSAErvJSD8jUmLghWGfFHxKBDW4S1zzS906WK22g/n0aKZHF4lMsn7pJTEevK4VRhXpU0XDF37J8EgiaKARuOfhibc654sk5LZfAzYQqxNqbqXVeo3wGXJJKucPSWr3UbhsAFje44t2wBg+LJAjFJ9F/LiDKmXko/cRG55zyjXyeAx5pyjVErhV5OUnBX4rdNrLyWGFwENkLoYHvNVumBx2rwea+npFsn7lNZF2AcfDew2B4BDuZYy/ZybSR7pKVRup/ZNQEGD8YPGrMlRRdY4NBc2xW7X/qg2Qeua2t/2vM4oZPwh6CeW6dSHBTXYYezuPH1S7KXeMiO2MQJjsa5pkodMx1DiFX3BXc
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df1b0208-9dd4-4b69-7d6f-08df545e3da2
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:05.0148
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OE89wxv/zzV6jaeqCmYIMtoIyANYfVlIzOIRXNI7WGfDj+bfnbptSJGaMGiU9ti0fxLj7T5pHxINYLVEs+py37VA5ysskyvNGN0ALu4onDw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH5PR04MB9524

On 03.12.26 11:18, Dongjiang Zhu wrote:
> This series fixes a self-deadlock in allocation-time activation of
> non-data block groups and a race between concurrent attempts to
> finish the same block group.
> 
> It contains patches 3 and 4 from v4. Patch 2 needs further design
> work, and patch 1 overlaps with Johannes's work, so those two
> patches are deferred.
> 
> Changes in v5:
> - Split out patches 3 and 4 from v4.
> - Add a Fixes tag to the activation-helper removal patch.
> 
> v4: https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjiang@fygo.io/
> 
> Dongjiang Zhu (2):
>    btrfs: zoned: remove obsolete non-data block group activation helper
>    btrfs: zoned: serialize zone finishing per block group
> 
>   fs/btrfs/block-group.c | 38 ++++++--------------
>   fs/btrfs/block-group.h |  1 +
>   fs/btrfs/zoned.c       | 79 +++++++++++++++---------------------------
>   fs/btrfs/zoned.h       |  8 -----
>   4 files changed, 39 insertions(+), 87 deletions(-)
> 

I've applied it to for-next, but with ab38d20c6839 ("btrfs: arm periodic 
reclaim on bytes freed, not net bytes freed") 2/2 had a small conflict I 
resolved. Please double-check!


