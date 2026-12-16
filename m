Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451410;
	b=yTIDyzBMUUFLHZP3Kp6vnB7qTCNP4PC82ZIPFhrAN9q6Ava5j3fF7AGFz2EN45ApQuEb
	 WhhDIjSg7cHdPNcqfxawhEgfaivceV1e00NpTGGmY73yTaHUzlTAiMqo5BhfRsAdq3qfx
	 yfW2OaIHLRdsKcxOSciPNYGRUI8q0lAm6qOKHzxUEJ817kWxB8Hx+/b8QOpNtE0WxiHoA
	 LwhvxBpujB17sXPFpG8FYbEuV76M1kGuA87TtB/j6EWDMDoPqIZLt2sMuks4zUQiwMdTg
	 /6meGwYETGDUbmL67V9M/m9lwkNywX2nUv0l97uj7v9jbHf9PJyM3QWnebsmz3GLSSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451410;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=X6wnijaU/EBl+QE8CZ7y5wNrjm+4Wtsp1j9r/T8AVDE=;
	b=OMxKvpJCJiD6nreYa8HLr/fCl6PnF5NgTh/6V7AK3h+Ea3lvrvKuHmnSeEaNsUt8Smbd
	 s59xCb+FfJjTqix3YvK2BSygMrSwMCiFFkcqevDNBWhjCOfWhssB/YdAMAl5v9x7GW+Vl
	 qQuHmJAhiJBr8hrDwT77U/9CCW1ntOrgl/iZdhX/G/Cr4hxBwpsNUQmoUefYCNsv6G8Sj
	 UlIRCxYUeJd+egh9n84AiHI9/4x7Q3tBtc5+PZfwus2aBCUeo2kmwNFrcZmqz8i7ymUvh
	 kw1wvshI1URuCH+klZoXuFhtMiMJ7h/Tu3mkdukRVGgXt8XI1cXux3cbPr7NyMeNIBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Kmjc4+2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0419A60A263C;
	Wed, 16 Dec 2026 20:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0419A60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Kmjc4+2a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oN7Dy1WSC/TB6MCgNtZaoX89kpN0XLIbwuZ39r7JIIfOHxR8iHZiVq3d3Fbzg5upev9G6byQUssDxW+gB2puArRZQiZpjc07DNR7dJlfmrF6soPBdRGkZbnY7uj/zMkuvOm+TBJYysRqRMxK6upRFvc+pxxeOW7mphlh4SitUU4NYV2E3lu6uRqJjx+yMx3zEb98u8xQ2xhdEsGpYoVVsRDIjrUEX19UytpjUlZYpwJe29gvIuZehSs4vPAQnjaNvzzMIy4TLKQ50uuYHFHcQGQ4JSb50lOe8TpoaODR0TNNNMgwhiW4D0Fcp3U7qujRnpXgDSoEqznv4K/5DBdcvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X6wnijaU/EBl+QE8CZ7y5wNrjm+4Wtsp1j9r/T8AVDE=;
 b=c3XyEjZvPBXoBMiZCYZ5DEh6fpjROdE/LskN0xoZs5XAWSBkGGZccyXWRkDvUa02mKvrerUupLobVBRX8C6d/ETIOOSJFqhvLD2gmc2VEaAgJhQtspZZ/bdKrEWh4QQgI3VuyCXn0J+DiBbsQa+oe90EDAI7QNPGlI10/DkQWLNNheHCB7LTnNCHAQgTqvo5dHDrRVDjFaprUWeQtBf37m649+VHtZCaaygxORjnpzWzynCyG2993FqEA/bzI0L/82WWwJYMoj1MiOiA0yGxfQRJHIMzzV9tG2YNgTAiZp6B5b28VT4bxIsNwz5Lg/n3CQD9PHsM4pBN1wFraonQvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X6wnijaU/EBl+QE8CZ7y5wNrjm+4Wtsp1j9r/T8AVDE=;
 b=Kmjc4+2a3oTxxkb5uejMA24qYH/KssnFumbp8ISANhxNYa9Q98MqrtY0rwH5MveOIbUWgR6gTr3WdvO3IhwDvdajYiZ5yaKYhNI6zAb7m+Hsh7qofB/7u5MKNmVyp9Y9hPOIdFgP9jBoI4hP6S8C/4JQ+yZRtCQ3PiovSh5ySNB0O2p2pAzEhdqg9Bu3frWZVUO+WjSSaYaj4Pr7VmHYlyooxayBt03D5RsmVAhuHtQOAfDXYHKS5It6M6ZaA8iOm/0mxsMwul6GwYxkrK2PwM5gvh2jzVWp4tEhra4iWgwPrNEFi3nSDr+ZErJOFYSeQM1Fegjgh1YXGC8ZBlPP8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:16 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:14 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:56 -0500
Subject: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0301.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6d::10) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 3338b0e9-318e-488a-a6ec-08df5baf9e04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Sd5dDD6HaDl3/FGvmSNVBd51+KY9+W0ZBP1NtNvsU3ldGr4NBDRyktYIuxAilewfAhZ+V595TZX/wYV4WzI6HjlELI7129ko9MSzLm+/5ax4W7PXS9IhF7OKl0oh3hLTec3+ZIbLUVNtvw8UPnW5pzRylLf0sYuj1W+TAH7ZZ6E5jRro1sn9PjB2BpiSrsn1OuM+Lqr1TNH6RDDVU8YcavVc7+Rf/eVVUgK3lBYHJFgQe7ft6fIhJMkNXSb8jBKV3StPMPnMCwX7dlEE6/oVEcaTxgfRYQWVeeLujeCIEUrILShOIj9pvwcCkrbjbk4mHyPxZZdZYzDXO/BWXRu455BKYyRdZE+vxlj0tVzgd3wy1EMfsHT3TcC0Ru6XAlTBZi1y5eppFRJdmdUJ851Ir5qPkE5AmMu7fEW7PmcUnhDVXPK+3KCXPMam03W9CpmqaIbi6zS3LnsWfXWR5S5InkWRphOBmJ/QaIoaHgtwbuifrA0N6RS+lBQxC3hkYiCUjEIstLkVKUdvn3oVW/A0k3/eEs+9qMN3nLwTzQKKQjFnrgK94BxD6pAHDSrsCA2dAdUrAvrPGkFjuqKcTTHG034G3Ed3HdNnWxj8aLBa0nf2eJky9x8+DdAzCW7xsZXk1Hl8H9GZ+JbWHcoLnnDuyHC2JZeTM6+Qs2Xu701XLCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RlN3L2hFMy8rUWwzUkx6UGZQQVV5RnVSaVo0UUdkNWQ4WTNSaEQ3dml4azhQ?=
 =?utf-8?B?Q3A2ZEZSOU5QOXQ2KzBmMDZMWC9TUEcrcTVDTkgrVTc1RThLRmtnRGRnZTgr?=
 =?utf-8?B?RFBRWWEwaVdreVpVZXhQQUNTc20yZUhtYmJjcys5M2VHV3RRcEpKcHp2VmxS?=
 =?utf-8?B?UVRsc0V0d0plemJhYjZIZU16dDRhNElvRWx3ZURiY0ljVXI3SVU0b2RrQjB2?=
 =?utf-8?B?Rm1IVTJJUW40SjBFSGE2OEhhazBkTEFCQkd5UGI5cnhpN0Nub1lkK0lsYlBx?=
 =?utf-8?B?NFJnSlpZNmZDOVR2VEVQYjh2VEpTMWVWVWpQQXNKOU5QcFZMVE5heUY4RlFS?=
 =?utf-8?B?alNtV2NvZk5LVGQ1d2RoaytBS3pzeDN5ZDhUWTM0VnhvU2phditxb0MvcjFC?=
 =?utf-8?B?UFhXSVZQeDQvVUs1KysrNVE0NGlBdUttNk1XZjF2TWZqa2Q0aUlXRWJkeSsx?=
 =?utf-8?B?eWVEZEZHTnorNU51bFB4US9kVU1KUDB3dWNvNFJjQ1Q0bEZERE5lSG8wZzhK?=
 =?utf-8?B?MXpVazdVMzc4ZHdBYmhmMzd2QjNiWGk4NktCemIvbmF3N1ZtMm9HYmZIaFBR?=
 =?utf-8?B?RFh5SnYzckZYeGZFaHZiNEt2NkZ6V1JFL05NRVg1Nnl6d2FWN1BQcGpjYUVt?=
 =?utf-8?B?L2tOaVhZWUFrSndnZEVsdHIxUGNCZ1lIQ0xnYnJjSWNJRTBDZ2VNcXI1eTl3?=
 =?utf-8?B?OGtEVlhyOUZSUFFFaVAzL3N1RnBiTFIrY3g4a0V5aGVrMHN3SXhWVThoNmpm?=
 =?utf-8?B?ZmN2M2Q4N0VEd05VZVdRTGxGdHV4aGxOZWRhVG4rVTJPbDBGWDd5OVRWSHJH?=
 =?utf-8?B?dmwzWFJpWHd6SXQ5U1B5SG5pU3IybGhuNVhWNzNabXcycmdpVnpsbFZNUG1C?=
 =?utf-8?B?blJDSC9MZlRaR2hWQ1p0cVFyT3F1MWhXV0NXRlEyc1IvdG9EOW5oeTc1azJF?=
 =?utf-8?B?cHdCWm9VZHUwbDkyZDJtM2FrS0JGUmkxM3d5NDlMN0Z1QU15aVFTMGJHNzF4?=
 =?utf-8?B?MU51UGFPWUVlNGZRbEtpZGQ2YnB2VFRDbncxbkIrZ1JFV2ZzYitPOFFPeUhV?=
 =?utf-8?B?SDdPWDJ5Q1ZzTGFlN0psSk9OQVp3RlcxdlE3bEQ5TUkvUzFXVlVXZlliTkR3?=
 =?utf-8?B?M0d5MHpHMnRYMHZVeEdJUHcyd2p4NnM5d0Z2Q2t5amxvZ2tnVld6NUVvaW5W?=
 =?utf-8?B?U0trK21UTTFieGdNeU91QTEwSDdXcWFaUGFicDBNcFNhcUtiemt4K0crYWhV?=
 =?utf-8?B?YkI0ZDJ0WHQ4cGRoY2cxRXcvQktmaXRiZFhmOUN2T0Qrc3hja2VYSjU2RW1Y?=
 =?utf-8?B?VkE2bUVZQ3ozV2twZDJLU0pZQ1NzaDIzVmZtc3h5ODRZT2Fqb3VPQ21jWnNP?=
 =?utf-8?B?T0YyNFRKeWt1dUl1enBkakh6WHk0YURnczBEZUR6T2RVMU9NbTl2NmNBSzlN?=
 =?utf-8?B?OFg4c25weWxlS2dHelNMRW9lbWg0RFVlUnhGOENrbU1Wb2V5RFFld1N1bTZx?=
 =?utf-8?B?TnQwcTFSRDRQeWVIWXMxRXYrN2tOMlpURTRNNkwxaXg4S2wvMkp2M1NhZDdk?=
 =?utf-8?B?djNoVkQrSDZoSEtxbU8xZ3dyK2VMSUxTdktUR1Vja2NaVmxPTUNrY1JHd0Vh?=
 =?utf-8?B?eEhseXRhdXA4amZsSVkwNEVaYm9XT0ZENnpEY0pHVkxPQ0NmdG9hQUxKWDJx?=
 =?utf-8?B?NFp6Ukhlb2JGY2tjZThZYVVxNEtzZ3d2OFVFcW1oTUoxNGRuKy92S0swK1VH?=
 =?utf-8?B?cWpFZEJlbW9rTTVYOFdrelNuQlhkMkRjdldiZXNqYjlKWmllT20vbmg2QUxJ?=
 =?utf-8?B?OFpibjJMNnJta0c2WWNaSk1wYjY3T21aQzBQRmh6T2xBOC90QlF1SjVkc0li?=
 =?utf-8?B?anVmZFRqNk9hQ2NhMTBtNStiTm45ekpRN2YxZ3pndjROQ1V2Ly8yelI4dldn?=
 =?utf-8?B?RFBVeHg0TDZEa0xFbzRRT3EzSUUvQ3MvUVZkQytWYVFhTFJraUhjeUc3bURN?=
 =?utf-8?B?UlFFZll4L09xVktqNU1FWGJra3JFd1JlVXVjUUs4SU9HMVltWFd0czF4NlMv?=
 =?utf-8?B?NDM3dHRrcXJpUHZqN1RnUFd0aHVFV29HTmlMblUrS1FDc3lUQythaHNqM3dY?=
 =?utf-8?B?VGdmbmVueHRKZzZIUVlSRG5kZ1hrRmlPRE44ZTFmMVVTcmtId3BRZ3Q4Y0JL?=
 =?utf-8?B?SXByZnlYd1R1SFo4bjA0TGhqNlRBdk8rdHdlaG5odEF5R0kwR01QVW5FQS9x?=
 =?utf-8?B?MkowamhIbkY4RkJjNU5aeVF1UlJSc1cyWlViRlVVWExFKzdta0JjenQybHlY?=
 =?utf-8?Q?OgCdmkHpBsnRqjW4Kz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3338b0e9-318e-488a-a6ec-08df5baf9e04
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:14.1429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uig8eJMSGQ6luFg/IIqntwTCTYDPGgB2rFmnsb/4fCvJioab0cOvCkbgZY7+f7lz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

kho_init_folio() only rebuilds the compound page, so large shmem folios
restored by memfd_luo_retrieve_folios() lack PG_large_rmappable (e.g.,
missing KPF_THP in /proc/kpageflags and skipped by
is_transparent_hugepage()).

Call page_rmappable_folio() on restored folios before inserting them
into the shmem page cache so they match fresh shmem allocations and are
properly marked as rmappable folios.

Fixes: b3749f174d686 ("mm: memfd_luo: allow preserving memfd")
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
To: Mike Rapoport <rppt@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: kexec@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
---
 mm/memfd_luo.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index 6b68220275ebe..52051dfb5d53e 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *file,
 			err = -EIO;
 			goto put_folios;
 		}
+		folio = page_rmappable_folio(&folio->page);
 		index = pfolio->index;
 		flags = pfolio->flags;
 

-- 
2.53.0

