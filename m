Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500039;
	b=DsQB4vJJVGtREEVsEd7UzFq8gyZZ6KSNJdHm+Bu3HTdHNyJLu4j6Uc90UYb/HuHUYU0G
	 rIg2MkucSnb+Kn9acCw02FDP6qlT4nGd7CutAJCNk+N5zu+Bd/2gq6h97rzmaHE/AxCI7
	 tHJ1cMvk0VOygqpZ16H7xbXBygdbprJTvGvaacX9+Vc/pfYM03ZK14qoMaSdA62LFhQ0G
	 6cyGDSb/Qke8u07CR0kjVPBnY8MgXqy/VsBGwYI9T/1c5hEtB6sdS2dK5FEtACGb0KGyY
	 +aR8J6KQhaT3d+66YtRpLcI9Eoq7hSqbEfUtNKFTOYyN+Osj1F/UND4bqPSV+te3fLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500039;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=KYpQiiqEqZB7RZd0Cg6WBAYNVioV7kxHcZ1CX8GfthY=;
	b=ze6smFO7MYwHC2NQtP41ClDg3Nm4RQ5gW87If1iv2O/Ts7GKvO4lfoOJv4hWQE1ouqRE
	 C6qz/vSeK4opadt3lOnaAU4OzEA+jbWbu5uc6Ol4JROPHxXLv7gxW4cHpkFXqzeCSvl0F
	 9/wDaJ3QfJTS6RdrxQhdBHhWikVScNiMWM4F6NE/DPOFdKTbPq6Zce+AMviAYizlhJCN5
	 LFqm/4m2Y0hUTpSx6i3pJzcTZIK+sDENXweuxBYnHhUko+wbQdAqu6197W+FbSqqm1j8w
	 Sh3XKngH2LPwF4P7qI0k5sJPQYNY1KdXqtbZ6JiMVipZetcRXsI3StMQbaJ+/RgS5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VjHtlXd2;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56479606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 09:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56479606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VjHtlXd2
DKIM2-Signature:  i=1; m=1; t=1797500036;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:KY1ZuFM7IrsVDHCreyGPr0V1MLhT
   cVzvUBFBYvcs8TXkdWAPheqweQ8pWcachx5D7LAIa4Sln4REed44gxSlFs0A78tg4SLBwBKZKTp
   vTGi2JmgmebxBQddsm0+uDuw9qIPku9pXcQ2J1vRpTYvduExSEWQqXqC7xQf7sr8/zSkGa9s4yU
   vrkIGVVzVM4j7NtnEGc0H6YG634RCmckuqs1uh7k8hdMJWWJ1jVz3orHyqMXdn0rHybxap6wMIX
   ZVjQdXT9WGLIs8A1QP5sYJrxZOvGqQ7ibLenKmSiQ4vNlKSQNqm8tM3KTHW9r/nchqbc5kfvuZ9
   u9qshpPorLNJow==;
Message-Instance:  m=1;
 h=sha256:
   22kjdjupTES9BprojUS50q+l9toz2iIh/XGFx0onpg8=:
   b3cusvhtdb8/laFvKQAOWO4R4je10n+1ZFpXk1PZtos=,
  sha512:
   u6iSc0UgqD0mw1gOj5VkW+b7ECHqUZup5X53mPF1efgJLhg7bvZkc6YMNxbmg+hIq0bM4dEM7Sx7yprDtIC5jw==:
   CnxjEjYYfFMpxORpAgh2KfJgwUCAyFNq/OkYgsY6JLvBqz3frNn6VBcVLjaOhJYUCfwpxkE4n8sl4UQexhAEBQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797500035; x=1798104835; i=quwenruo.btrfs@gmx.com;
	bh=KYpQiiqEqZB7RZd0Cg6WBAYNVioV7kxHcZ1CX8GfthY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=VjHtlXd2VNvWiqSgHXMmT2LQG5r2SxTurDpaa56209YDA2VZU/RA8VkIBNDpgrW7
	 M62dDYT7J5quMVzJ4idDVS8W/Xs3z5OHAtGAm20Oaw4DNltKjCdjDIttSjjk0Yvlc
	 HGbf2o135uVId+AMWX9wjhxDxWSTlF8K+ZSpH3po/AxrFfeuftwuq0n0EYVXd8KGb
	 XShKbj8ujmerMKUA+di5WTtdlwN6wnOaJ8BP0JtWSs8wfUqMS9Q87pMzpnXCmTMpx
	 mn7hkIWcuWQveKIrHToxPOTO9EXlS9w/u0Ockio9w4xAfYCdeEGmHknYqDrn0qpAM
	 Tb+jHVmoZUm1ww5yYA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MvK0X-1yUa030Okz-00uVNw; Thu, 17
 Dec 2026 10:33:54 +0100
Message-ID: <507f3539-07b4-4a5d-bdf9-043b60509ee7@gmx.com>
Date: Thu, 17 Dec 2026 20:03:46 +1030
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: tree-checker: reject non-dir inode sizes above
 S64_MAX
To: Jingbo Fan <fanjingbo1@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org,
 stable@vger.kernel.org
References: <20261217093035.78465-1-fanjingbo1@gmail.com>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <20261217093035.78465-1-fanjingbo1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:udwK+z+YsE2hSKlqOp+XgnfbRuwuSBe6PDMcs7WtIQlwJc2HnVd
 g4R0VH2mPT6JT6dK2fT13PjBa+E9WnThl3pszYcvtlHDnIOs+KLaHEwesuefn1/5vnObfFb
 5CB16FNwkjvesROIJBpYehRAJexGMEzjN/5/a05RYrRv7A7yf8uhyKLSL7QUpeHb6L82S2d
 B2fpNVjilcgXDxUjHOofg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:KgR/mzSdMsY=;gvhQ8uzZ72kI6+4fhww11d7Ugav
 yqcQ+85JbrW3t3brksrhw5xRTwUNnUMFhIoFW85Ch2PngPxkuqZ+AmorQhwHWM5E2HtXxtKSG
 /KKD8JsR/3rgHJkFvS8p1YeJzgeoBSZKh8yhAf1kaOdnl2s0/A/NAXcyhf/Tt3gxlYyXqR3Wq
 8IiJj+7SKtzXG3EFPqaDY2BdkwK3Da6II/8EET53+Q2R6AZel+5O4ZmZNbDiLbTffSw9GmhjR
 +ePJGK4h2ov3yzH7ET78poSBeBPA1Yh/axfzJiShKT3ROFbkVJY+O6ZAAz0j+sfe5nbkiWc4U
 93xG5ChB5adJ8p4dSI7NjO3GBIc6xbcCu5FEZHfC7t3fxMRBFZRzH+UyoZHCmoHEbcNSWZ9vo
 8t5Yg3/+U+W0ChwA/gcCJarjvdYEp3jPnNTuKLMMb6xKLaTtAKefh8/Ok/L6WQQRYLW5fIiPB
 Ty6cbyhmlmjQIj3T1Th0mS3NqVZZU6sBc35eKvhJxgcJ9XJlu4NvVCIXcurI+pyiSv1HopMhN
 rc2C10mUGYyCeAb/OwG898VlMbTqCAvtvppn7YhJMxMt2G8xztWKXzfJ6TpT8WYOdpAy3xMg9
 3AoqNveFtGVQprTo2SX/GTyHBsANeV4ylDpb7F6YVRpLEO4dzCjw2gq++WiRnLIuXnFaoC0Bk
 gCzgWU2cwJFO8vfx40CcqnM4mSRrfra2ANkcqO73H438btevlK9vCHoYMfqvHzrdPNkA7eVZq
 6u2iQZZnna9LQqH8yPhlWVxco5ZlZK1WAQfPfrJGclMjLdOqR5PO+TSIckKjZE8sn5uQUCR/V
 +KniYCBIkmeAcetf85D7UhgS8KqVL4tOutdi8d6Eh3lZh5plVAHmzQkwLave3oB95TyJ20yuM
 pVlHzcv+mIIOeDlFhvssu4u2xCaqxdDHEual63yB8JJymJBDfilLO9RkUG5SVGf5tIF3vYO9c
 khzXFtkd5W4DS/cv7W2ddGWYavokrwNTWVi/braowL6EiDAgzjTjKQ3IkVkseYm76xp4aeohZ
 ZKbDQLPrxe1LHyjBWaS4jLFGpyecCpW9REMAcGfdGivfjHIFAbXMeQYejaxJHgsCMHXRzUpLy
 y01nl1qFtxJfDyHn8yo626fEYn4f925I5RgXmaRIaO6MJCPkIOLwmJhCbOON+viwF3lKJtZdB
 jjCSyVvpXeFHGQAb+R9N/BS6RfaJtvgdhL3/6NEMlhONA/vG/ugzP4eWab3PVv5vYVNE6zqlb
 hWOGH5ETge/8xH8/XWNIYl4ve+zxF0TFMdStbri/c6+rSPjIHLnFI8C4BKTTjmxcrNs6DSmvT
 AXXXWeEqvHFOPNoBKTIJsLqOtljyxczDrVzcSoRw2sN2JEltAahLeP6Sg5uXDFIB6Ul36it0s
 9V7GyZI5zmHW3fdZ4wboztnHt0mWjTv5F6TTBXw2NiHvimP+uK93eeseFC8JCjA8rwowpkd2C
 Rli321KDom4chI7R2onVIW/y49yHE0zqIB3EWor16zNIIeLRPqAFMFiV9fKcegiZ2gfNlR0FY
 b3ANlx+EG0p/ecJw8oVZW9GNj/F3mWVedrQ8lJsypdB3/E9/r29AXN3ZjxlBvIZjPsgSLY8IE
 koOcNlu9jidmHKsShPaPOQd6XhXWiNPQ5ylztoBtkZorkJIuIHLw23DDGqYCnQSKMr5od8UjP
 YMKf9hHx8KjQrvOva/fpY1e1kNZKjw4jlsNbCh9Ag+QEvUVmdzB/4c5dnoDFInJJ/kVdS0F+p
 BGMt6nSjcarN3B+SoxXsjXwuqWRA4w+qiYl+fvIC0yvr7F5QHSrnsDpGMlxpC0KEHMTEpuxGF
 7IAGtkrNZEhvhwhHR91lft7/F3N81lz+eWD+N0omlPm8zfIegQwxIDkeOyqKBDyxQgjDm7r1f
 ZrfJa1JzOLUBD8q0V4xhn/zpSOA6F8G9vc4q1ypjxrYYA78OEhSo/tEopYD2ZdBgD309KDqgI
 uPX2M+R//RMi29dBYqyDHfA/K322T/KBzXkFCqLXHyKPwdIT/cJXPkT4udce/YMDYIT8sTrta
 TxyI7WAeNazCmYcanudab4CdKIlmdvtLSMa4oLZS9pgG5XW5TiwNL8Ch5yOXK1tWgT4VcIYqK
 8hCsVL8oIfvG95mSMVUQp8KnYEIDMOQ3+z/OLAUzfW4RpbPecSD3FwgeSbVEr04HY8fP1Zum6
 NckKozNZJqDKUUfKPspTbV0ZxL6fDkRhl0FrIsoteZRqN6KtXQInYCvecPGHdA5omRVmOkTVr
 sHmembDFQ0wogxL3MNeLGFK3J96wseAeBz+Oh8cOzDoSD6oQl+KOVLxhFxVIWOFOuyFKUjlly
 9bliVapIjewBeyTdh9pUanG0xH/RsENr3FMWCzWGxv3b4ymbMRzNI/QOAlC3WetcC7iB9aVY3
 Cx5xmI/urOtpwM3eocy9TTltxIokYNmM8R7q2g9MYzGmH2hTbT8GxFdGjrRRNSks4NwxWdL0v
 gJoIfP4joItkCY1HzRXooAGU8H0Q5V6rBXQvi0qrYL7x2yTseb8Mi7RDObhF4ezP3i5sZ9Slu
 96E/egIC40njfnLBfMHfbTJkguabwMteWfbOLYUWWME4lFLtKNiooDsAszELHmh5FBFS2iC3w
 +aDHstbxgu3TPDqQAV7/zUIg38F6SAngP8B51ldc80DetAE+IteyN7CIV/xQUGtlKjkvujTMk
 KhTNZ9o+7nVMwW+gkg2thnbdwpkI6nSXt9F+QCXrSEPNbuoKKHdQLs4/gAkHMfyvsgHvXDfFH
 KE/nuD8bkL2k8GZ6NXC7SZxVudnoNY9ECCX3DrVoGjCCIN5TaDRlcrg+dXMb/XgnU6o4PjK9x
 TPZ4VYTtq/V6r9TVS8esLf8Vx3FOUiWLnL1rP0l2JRs972w3B7HCTqGoEdQQYDAhIVCWdwCo0
 41Z97IWov1l+NbxYzzDVqWmuHiAZW7YcZehoxmJMQuwT7IlfktccWZhRwMnrpYOHSTxd6hyxU
 6nOjwL/QDmTEKRYAde68gSOJYoB/2y6k+sqfHh3pU6KeTx1H+CpImN0Xb82SHcbTIZV07VDSS
 /E4XzWrHJrgyXxYq/6ud8Dw/oR6snAZzfw39o5vLL7ux3EPgkkmVJKM51TJmwhrpuuezF+BP+
 ryNCgfaC7yK8WLQZoxUNwuxaZUGQvS1SzCVjUvtyuuxwzn1uNQx46NAIh2akUn4rR6Vw62Bht
 09l8K9/rO+sIgNrZLwmZvD5YZS3w95X5dFgumtx8hvkLyZVzmjs8JcmPy51pK0tmFPskAZLfO
 PN2YrbmUjULc88Lajh05l9FuB04mNA9QGnDhqbIcHohDpb/ixZr/Pws9BGdrZEOzh9vQb3vL2
 q3p+Nv6oyWPZCAKeuYmASc91DBA1XijmT4bJGkCXAzA3QQ4pMgjmbOH2fNbMKlBHQpUqZSz4A
 yQmTi87d1onjOFXxj6U41UO8oV6X1bSVDqSLvJURNIB0SPVxH01+5F/CKwnjlr8pk4RT5fh8z
 zo1LXBpklcdb+2zcDIhrhohHvl9IVZdcwTmbg1fcTXz4vMLIwPG+pw9lwWEehKBL7ivm9+ckm
 lBO8ys4PhBBuBjQNFlASySqOG2OBlcZD6BAW1yBHWI/I5y+6sPWlULNrSbyL9hXhfyA9v8Yay
 ki83gvbr9uB1x88QhMlOTyudGLE/ZILaDEph6Wp7PdcsJT91j8d7GPOu4N0QUNfCLl9j9wTBh
 X/YsX8woMNuvkFplQ5nTytf1tiVnZfTH9EDD+/r3J/0MZX26Cv2tQX/ctDen87tlzZSMKoExC
 snWkNh9jVWVDWK+9yqNAzhAZBeomroiP3QxJ4R054j1uc6kJ+jUQ/MJIsxqdxTfsqF1g+xZsf
 Hwz2t4AA1ds2r5wmaEBMZGb7MHgoqpSFI60pQiId1K7eSvgF1FRdxOfatsvQ4uTQSYaHJJl5H
 hikgE+xNJUCjBuASJB0g+d5z0FZkHLk+Y8sXFYr13jXu/9EE1BhzQmfqAFpLUTGJXit6wLPlq
 TP4mZmJn8bBxsI6VaqSb+JNsok3XLaraBpciTdyLfko/J4bWJOXwR32hotYZ0xph5g/bqLrVH
 Wt3B3ZZ/9rPyzXqvWADXpwmrcDLouT+xzZJU14IS/GHn5pz2iFw2RT+mDQ70ahyZGdw8UM+Zi
 qnkl9a653+SHUGo3XpEVQW1pnJOz/IRMQmNcJUq4Tfozbqbd9rxVgpa5QWMySwdueE1C1jCbT
 537Fh+s1KCEl2Go78fsx+WeYS2e0pPAvTAXSRQPWoZ+BR6O/Qc1UYOwuuvajqpETrqlEkY6o6
 caWCpf210Mm8RQt6Y2ydeBtdXuqs8LkUvOYDstkPLE0MQYko2DcdErD/0HjGQGvE/VKA/O8hH
 q8nkMlKxcCnTKaRNdg4k4NNp96tWG0zwUNZFD282yR1JoX+tGS4ehZldp5rKVYvsjUvqMQhTO
 kzStWyAfwkWIdThYM/0Hv+S3yyQnY2EXCo08RNO5aeuldxpS3DPU7ltGhtnDSU6595/tqBUmL
 5P+j/fEGS0QTw1ZEH/58YEs5krhdUVYNH/nqWuqTGm5rxRiImVZJjB7fMP3fVHtO7QFa0aMAw
 D4XxxQ7F1/UNW9sMjyO0XJ8DIJpvC8MvJO0inxJhnGlmlyGh1GSaW9yYQAw3hW3joqW9GDe1Y
 dIxkZF4fRj/VJM6B8TaLvWwzWgvdtmfyk/Rd8+D46Eeni93m/7PtWSi1bKFW6ueKg/JFme8GJ
 HHFn5ZzaF2f0AX7+IPVJoraC4/Gzk1XA4r5ili0B25wtHmKcn64ua8bhvrtaaYJGWf6gi7Z3B
 bspCzN3y8S6g15/CEU0uyrR6n7UX2BE2UXZIkEV0XrA/CF5KKutWbGMHmnJopACEPrWCVD6MI
 v5qV2FrIdQbC8wN6LOj4MuNH++/iPyAgdH3ewaA13R7hwywTLzbrjjujhAFjU6YonxR13sgKw
 iXPTjoar8bDLnHMep8DjZzZivwHcPDFL6lBqiFGtG8YNoyDEq8pErxYO7IlmobHDqWQdVhH+z
 viattDEvYIh+XvZubPdbI9LV7HaRVEKB0Zh5XrX2h1+8/9jnjZzl8VV7YV+WeIy1oIzGKygSa
 /2Zwvpjo4FtLgegvakLcx+RFf7sqM8L8+5rtxs0sNIh1j/XAwkytO8lbI7THMZ8AAtBiuUqZJ
 DJdsKJcd+qsyRqEjU2ejWb3xFhkf60OkVo242Ryeon7L0C9lU8QYkEhNGFq4AxPxINXAB7Cfh
 vlg3zkoAVtpi1xSOYRr3UhN1+fke4WReZp+JLh9zR6PXWwSYidqvtOWAXYAHH/sOqquxvfnIi
 IcmNZc8MRF0UHXGc/RAL9Q995MvOfUwAPparT0bBcSwv39FVMoLWOcUs8u+4fFK0dsnItxg/I
 y4tZxVjjZpehIOy8EmngTJNtCGHsi1heo04vDhqRHwZ+TIWZvyj6ZHFsmRiI6fD4xndbYFh9l
 Dav6GfkL4nHjcxSROxaO7h5CS2bSrxnlvTepVnGM9+0B5pZfE19I0uiwG2HjVN6toI5MC4lMo
 zr03LsuqZc4R8h9WJ9V5hHjKn3qLq1fVuQLjsBBWhM2ogzi+tMj7nnbzKMtupA7e+cUSsyyD8
 dz7hlkbYNVDc9j+N3ayB0rOQma/j2UHhp41SMR4t/uXqwI6FsIomrlmj0xVhpnmGb+iX+oFAF
 Hdm8hBEhjMyFKmlUeFGlq04GmaFDqSOPqeP6+LLPLj8UY4DmDvhV2qleVCtIh8Pqdc1zamtNo
 Gl20pX87TA6IDUqmVcG1eQqHZCeZ0KRP5pReUtH+1EVCX6n2J8uWrS3DfcDJ4WY4HQv0kdWM0
 AbgJlkEEs02R+j3q/zRkA2jqaWXhi3G+bAkPiBkih4rIk+QIi+pN8aOpssoCLORnnvwx1AuBi
 nK7P3ybVfIFdc76zJ1iVO8PODsBdwfYNDnsAy7wHE8aM02kPo84gAw1YU0PsTIUkC5wkrLu/l
 TEvlMo4L6JC9TR3wKxTKDr3xF+EYTiVDZqFJqDFqKEXi4RL7rCEdobdZ27EwrCHVePhUgpJVk
 K/8T0f1lTuWDdIf0ozJN0/QlcsNQeCWXLW0zk0qsWwC65sLrupzip/tGYKvaG31CH5VlUXh4Y
 DLy3cgTNrTc4CXPLd6bWr2h/++1tnGkG2PMt34JQ0VgSaJqD5kiCjA+EyM09WDNCTizOjgsiE
 lOIYqOkKN3qPFXK3UQ2SUrxpYvoSDp7nVFRHzBxVAa/MXBhHiNmj0sOvXIC8HKPntkj625aXH
 QjnIvrzdT3IUwVsBqX9oQUXW1A4jtPgpmDdt7MZpnAFz3Zu3agdFdyBem3O6xvhf3dtra+L3n
 HMcB9pv+Z6uGT5K4iNTC1BvvN3jYIROu4l7h24fYLweU4aqGzRw2ZATVpFdv+kdOZVX2+ZFmZ
 zgb67a2dfHpmy2koI/knc4ILMypWFPZJSrqXxEqf10Dunw6CllTNPgQ8ZZRivssIvrEICC8+1
 g89rMQjOunmGrxnGR+SNSAoER8cyVkog0Ya+rLEIDcGmw8wn/HvDCgtRm1aBNdHEtmprz8IJ5
 +kRM5eYcMjotWlhnwjdtM/UQyhmmuBbdIjoE5qG8xMsoDwjruthSJjIj8Bf5nZGt31+1kghyu
 IJ3QNzgxZcvlcOCb07Ykf1vrEc82wBvxDmVmxddHFAF98yTyTWKWcMQ0HcpaSXxRb1aFsS1pa
 EWUqxq7tzw8SriNYGjv82AjM8QgId0D0BZRhSyCIri+OsagkH+/WPWu8SqcV+lUpoyoOAyl+C
 gDnIYvxaDvHCLcti2KKquHtnW6KX6+6Yka9giayuWAStG7uuAQTDoqHf9GfXUc95hyrb5w075
 ZR+CmK0wTEYfLh2HxEBCT4xcR8Qcb3E+N3ejxa1FPvRhBaY0e2nBjFzNJIhI3tE2CIuOKMt5J
 LJvLEzdfGT6Y0FFZHINY/hk7mWMCG5yoWXbemIiDXoQt37NuHDChazt2Tz5G4vEBRwQO2M9Wa
 B7www2F3YJtpd1fTk/swpE0bDxEXS0prJA/z+MppYmvjLxLzrtcqqX878+2EZ1wr6Tifue+gd
 XxXZ4DTt8cQFo5TUVJmhNhVji/pyTVigrIzluflpJxMdmLGxyt7VkvvH942btvBh/MrLJ6E0C
 FzYgWBz3l73vWZ9E+BqM+6rfLvvHfmO2Um0Wy/N5Obbnz7+FvvNGkqxti/uL3aYTQA7zSCW6n
 PwkWqYBdiF1K/KtCKYmKzh8ZB7k6rUkosXlCTIGw9CyOk4tt6DP31aIC7ZtXW2wMFXchdNagF
 ckR7Q340U9EhDc4F9qaBJISpvl8rJcLw5AAwLWYM9+CaiVicPJeISW1lReoXf2sK8VPzpGSao
 s0kp5KexjQYrUr6kG3wLmFCilM5N/Vt6dyfLb7IPla+9MW4wT3YHfp2oKB/wsLrLvb2vTYx7f
 6XWb4STyp71cRlP



=E5=9C=A8 2026/12/17 20:00, Jingbo Fan =E5=86=99=E9=81=93:
> check_inode_item() currently skips all validation of the on-disk
> btrfs_inode_item::size field.  Because VFS represents inode->i_size
> as a signed 64-bit loff_t, any non-directory inode item whose unsigned
> 64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
> btrfs_read_locked_inode().
>=20
> For a regular file, this directly breaks the buffered write path:
> during a buffered write, btrfs_dirty_folio() compares the unsigned
> u64 end position with the signed loff_t i_size, converting the negative
> i_size to a large unsigned value so i_size is not updated.  A subsequent
> call to pagecache_isize_extended() then triggers its signed
> WARN_ON(to > inode->i_size):
>=20
>    WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
>    Call Trace:
>     btrfs_buffered_write+0xf82/0x15f0
>     btrfs_do_write_iter+0x6c2/0x8d0
>     btrfs_file_write_iter+0x28/0x30
>     vfs_write+0x610/0xee0
>=20
> More generally, no non-directory inode should carry an on-disk size
> that cannot be represented in a nonnegative loff_t.  Reject such inode
> items in check_inode_item() with -EUCLEAN while continuing to exempt
> directories so legacy filesystems with historical directory i_size
> accounting errors remain mountable.
>=20
> Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
> in a freshly created mkfs.btrfs image and recalculating the leaf
> CRC32C checksum so metadata csum validation passes: unpatched kernels
> reproduce the pagecache_isize_extended() WARNING (3/3), while the
> patched kernel rejects the corrupt leaf at read time:
>=20
>    BTRFS critical (device vda): corrupt leaf: root=3D5 block=3D5242880
>      slot=3D4 ino=3D257, invalid inode size: has 9223372036854775820
>      expect [0, 9223372036854775807]
>=20
> A matching legacy directory underflow image (0xfffffffffffffff0)
> continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=3Dy
> selftests pass.
>=20
> Cc: stable@vger.kernel.org

There is no pointing CC stable at all since it's not even a bug fix.

I'll remove the tag at merge time.

Reviewed-by: Qu Wenruo <wqu@suse.com>

> Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
> ---
> Changelog:
> v2:
> - Remove the Fixes tag as suggested by Qu Wenruo.
>=20
>   fs/btrfs/tree-checker.c | 16 +++++++++++-----
>   1 file changed, 11 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index a2aa4013e..70b3fe31d 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer =
*leaf,
>   		return -EUCLEAN;
>   	}
>  =20
> -	/*
> -	 * For size and nbytes it's better not to be too strict, as for dir
> -	 * item its size/nbytes can easily get wrong, but doesn't affect
> -	 * anything in the fs. So here we skip the check.
> -	 */
>   	mode =3D btrfs_inode_mode(leaf, iitem);
>   	if (unlikely(mode & ~valid_mask)) {
>   		inode_item_err(leaf, slot,
> @@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer =
*leaf,
>   			btrfs_inode_nlink(leaf, iitem));
>   		return -EUCLEAN;
>   	}
> +	/*
> +	 * The on-disk size must fit in a signed loff_t.  Skip directories
> +	 * as their size accounting may be incorrect on older filesystems.
> +	 * Leave nbytes unchecked for the same compatibility reasons.
> +	 */
> +	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX=
)) {
> +		inode_item_err(leaf, slot,
> +			       "invalid inode size: has %llu expect [0, %lld]",
> +			       btrfs_inode_size(leaf, iitem), S64_MAX);
> +		return -EUCLEAN;
> +	}
>   	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_f=
lags);
>   	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
>   		inode_item_err(leaf, slot,

