Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986044;
	b=dVF9+urAvgWLVaOVKQLtVBSIYTXTT33aJ2Qhs6DAEaG4Ab6dZdlp0ny3JikwRwCJTdoQ
	 24c9VWZtqYPsZraU2yq0fORbm0Bd+eWLyinALQhbU8TCc+iKOxu2sv0s9YvC1TJW0/3x5
	 CyhQyGc5i1V7VNOO50RQ7g+r5aTWZ42Sy6MQdFuvjQztoXQhkA6T6hjRWdftSowYkMdRG
	 2RZCdVeJtszwCQgcBrQjjYyUa3Ws0rCwI8iFLvCuzbim3ehpsIMpOnpEDtf/SYOr4S8Aq
	 Xpc85DFvuFVf281ybNA0xLr7+kLD4J1InVMltu8guZNjezYZF8p7MHlAlFrmEYerozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986044;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=0DIApQ8zQO+2U83ynsWGKf1vQUO976CGqgkKACjYmOQ=;
	b=ki18chD0E8O4VBo4zIslGeZcdpRGTQhs7bgqh7b6D3VB9ocpDvhMFAAwStGAEQsqSpKc
	 HQ/tGf6tXjNvf1peRte4eMwtZcwpXq4ru58BGxD11TlXDCt1JIOx+D7fMeejSUBLK/hEG
	 z2r6wi2FSq/AHVe3/zipqvnIlQ9qLoX1qNx9/5//q08/1sUrIf85Bnmdsz48W/cIJDBDn
	 Rw4wHrs21T3JONprxqD60Sr4iFNmimNyu5qaqZ3pM9JeVVq+Rv88gO8e/cmqHZofwNzXn
	 ZVGPlhneF+wHKD1MuTzG4swsue9ZSN5Uol+XhcaY9kPWTwGEWbYzA4VikjTdf9noIJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=toG54xSU;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E5E606A31C
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 21:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E5E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=toG54xSU
DKIM2-Signature:  i=1; m=1; t=1795986041;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:J/Zo+DWZH+1wnZNh/3U2TpE+uO1r
   6J16sUUbBUDrINQJ4Omf5UUXPg9tUEADvwyJx/DQYbPvUrMTj/rJTMjd/plFyyGnTU9GvhTWnKs
   eMZrNQKgFAvN0nynOC6/+rSVJtxevRJci0SYjDttJ9OP6vDSERnpdk3N/vYSnsIXpJ8ZN6O6iCf
   wfsvQIrNv5UT/A9B5uHAbs4LwfkpenLEKU0How2iGDdG50zk/ASrr0v/B/iEQ9cQvIXros1U978
   TXRARMA0byqBstJHCx+yVS070q5fWN02vblMqGknu8lf+qe7Ue/tC09BVojfm3Ayq8X1umh2hbk
   Dnn4jb3uYe4f6g==;
Message-Instance:  m=1;
 h=sha256:
   ync1k3MY8PuPCYf3i0P1PcnApOFOhiqGNC6ia1ZJwuc=:
   h3ptACT2qByRf0tTkuht+SYTc317UlSg2qrpfOqrUTY=,
  sha512:
   KAg0SkwwYUn1DdIfwheA9ZIsFL4Q5t3NqLbM8BnNGn1CprKitxjgjTk84p2o7Kg8git00L51kwrLVSq2fzXa6w==:
   q1BtOvPxOqKaBE85gGwrH4+f+jJ6FsVZY+21+fm8HQiM1tNc/tQ3gqaxRuGdGgPEpWKWzb0oIZqdQdKUvQhqlQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1795986022; x=1796590822; i=quwenruo.btrfs@gmx.com;
	bh=0DIApQ8zQO+2U83ynsWGKf1vQUO976CGqgkKACjYmOQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=toG54xSU/tSiCrRMt4S23v21OKN8paAxOGaJ9wcDjVStP0yY3kAdBVyBEO+F3UZc
	 V+OoAcRInzbNtEEB/czlrjOFYP//Zbs+trwXV+4BoNnKoUBOkkDZ0j+VDJ29jSep/
	 0x5mcQBm21Tn9Dui421yK9/JsIt4R95WfiDJpOeQiTodAf8/m36SrcLXT72q1ZqcP
	 heF9bCVv5KKgUdrYJRVloZ3zG/nK3mQvSaPgXjnd043+bIuhBQ1TIvNFR2gZF5Zza
	 CGfSJKuz//SK1fyna9vjl50Uhrc82Npv8axGuLkruLGcHR7Sz3cskjuY3h9MrCZVH
	 rEl5O5aJQq1CXjDOwA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1N63RQ-1yZWhh3o9Q-010ELr; Sun, 29
 Nov 2026 22:00:22 +0100
Message-ID: <945b0a58-b806-4f97-a685-70387235b9c8@gmx.com>
Date: Mon, 30 Nov 2026 07:30:17 +1030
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
Subject: Re: [PATCH 0/6] btrfs: trim unused space when relocating data extents
To: Ismael Luceno <ismael@iodev.co.uk>, linux-btrfs@vger.kernel.org,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-kernel@vger.kernel.org, Qu Wenruo <wqu@suse.com>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261129133125.3293-1-ismael@iodev.co.uk>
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
In-Reply-To: <20261129133125.3293-1-ismael@iodev.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TCiyjnXTIr+k69604cVh7yCH22Q4iuhPUhMFwA717agmSr4pYnm
 slTdWTZ+MNYaN185Yy+dwUVrBUYu9E2nLSR9e4kwmgc8RH3zith88srXB7NyVbWGRVRuHkU
 DxxBcUd74vmg1NHy3EcEajjGUKDU8C2nc7qMr/m2ZtnZHqyU5vvp+M/6NHn0HnUJ+EwxfzM
 ckZoD+xPbqJvRR8pwpWEw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:QD3V/r67atI=;ptv8xc/WzoFvCNEe79Vjk8f7B+h
 uDd6V3OlEzzmT6ELKH7QhLoKmeIqx4LqZA0FJsLpvn4pKxTU7WHEVfU4kZC1CWDGxGfW5dDel
 IpbCsTZGc/y5rwNcdRuhQMGkzAGC6v5i4xU5fGEpWDaZ+mf8D0EvvMD8uKRRDdEfTMvDwzc+h
 nsTXrQ875EpFF2boYYPZYHVnascibZZ2LllPVSqabapIAuXvLATg86y0aXZ19qsFOQzO1hQma
 pbv+nW3qlnZ8IS2lIkNucfUFNCm8oxXLSyQOvXPlO2S3ufyOYabHnz+qrL/mh5tDaXu27rHLR
 Mxouub/ZVGMDnJRD0UQirj4jVDAuR3pK/AKybFAIyxShXfhMNQmsrTecT0NR2wcJ1cU7dJb3h
 9JKmH7Dbbp05FAYMILdK8EZbrsj90UKtRk6a668CepKtWx7DkDXwdiPE+GdC2wJLiSRsfYNKv
 P5W5DIszmLJ39FH5urrMeshtB4JNpG78bvWNfgMfzJiyLFyLuvThRTRC537IXfUEmDikhdKAA
 VnXQKejeBv/Li6UgPw+1Q5fpsZ5k8rVf8aHOKkIdUxQrjByM/HkAHmbaR2aD3Y8L0byzxdDdn
 o9Ak/5s06r4lzOBPpbrqB/7s6u7ixUx+eEqLRV3cxcMPlyzJiJZ5ch3IVefKLKf2D9CrxcdqB
 sRLc/jTFlHKWb47eiKk/31KKgMQoAmLts7ScPVy3YzpiAmQo8D4X/W+79V06DqliogvH8EVz5
 n+K+svhitMqgFDeXzeUm7nq8RBYwEw+teyUhVriXx44YF9LFhdp2W2m38K3hcmBaI29qkjFb8
 zBKflj9drtD1dM2zkEWperEbhqU2RdWoHR37Lo4JowV6ad+KDDvCHAisCZ/mqGPmcpU7IPhvD
 SOD2KYDuYgJJNxuIxCHgsTZxFZZyjbYpDw7Iq52NUvBe5/t4xLBNsInq0fifUUuzNw7CAi/Sp
 reUg4eQm6j1H3w0Yu+iQ1ZdmzBXBp0w3flyGDxvM1cRmiQ6Q9BF7PLzjIv1Ze65KBLDZ36YnQ
 gn35vIZ+SsInArHmgj/q55oas1oW/cwfRrGXw2C0Fz0mKenD9E75uiaRV6aXhVJ6A2A/7KjT6
 H4GuklEbURxSEEWOwpxPCMOKPtmvQNtKIwkLSpI2WStP6aZyBiP9J8nZnInHgleYi0Aisf+ip
 5F1/BQB95pQ4IMT+mP0VA6tCNAXOyGnrX6qbcRlQGaOPk/hSiANs4hFBszbZpy424PK2bi67v
 s0AKvZWBc1dOcpxVdV2pI4XFu3J9j4hPlfeuuU9oSMLuHkmwfstFp2g/w4uF75glhjTbBe4rz
 3/6BZMh8Q47caF7Nfp4HotRr5wyqQ2PfU0ELC2neqUOt4EvIAppRDYxDnR9JztrDOhRW4+Iok
 pMnzzuV11hOel1bLoEohijfqYAdJ+W0VS6zK+dfjUQKa+F9KhIwcGnleuyrl7v/+uxVsKK9/1
 OdJh/6gWRR5fosUsVG57Fu1vrKE+oYlPMMatctt3th7wqzGeehuCxadv2fBDusyvaZvf42k39
 p0ccz/x7t/AkMzX7X7RnT9IZg4pjktNhABd3Ju2bD57WmuK9H7ct2v/6lfOLwlaa4RCno7WK8
 3ekl8Lbpxz1GMGxPhJaquajgfLukt42hZNtUMNxlhiiV7NWXX5I+PT3jzw3FF8qtrtqHtH0yv
 ajmAOPODVsZSG8uuwgcj/j0WZ5SZEeXCRGxx8H/cbsHZl2GTicqSCvOkVpd9Rkd4/SkCK+TuI
 a4IO/da+8j3wcgo9+S3ic1uvAScJ7Vp7c807OWAI5r3dp7Gs7VBfLxr98ia2YgyeVLRsJl4HR
 Px5NfLPbbz1AvqYoRqfgGDApSwlH+j17TSZ6u0EAkxV+wNEJoRyOWi1mNKOF5YVJk3szkx2er
 XU4BzqvaukfnaSxJhypbG6zbn0MB9zue2ooCIHTNqmuowpewBbTR2bvIdjVTwr3ytK5rfCLW9
 /ctYCnnB5WIiIv3ZCfKPAlcMr7/gVE5j8Wi4+8rZQqeZoZvlBZ37IMI+53YfmjzlySZoxJlUK
 yjb+QuJjEtt/el54M4Uc/4ZlSKpRQQL8c1UwBz7Xo3McdkNvrmLNyguClnsw7UQ/w0GVJiJuE
 pd5g7eK76mSZdQK/oMptesMu8x/QmokoGJzn5jYesOc+5ax0YeQfNwAeRl7SP/AWhwvseD2aL
 RLiZj5oC4UN7ESG/+wayG5dlyjYFK8Oi/lA5dQBK9CGZ97reRor/6JkUlyHTXPJxBil/blQYt
 avsCi/29r7Ye56GYpG7VcJLeGlLFlH8tX71KmyATIZQvHzd9t8Sm5CCDUF9LKJwn3Rj2Ti8Gw
 hsbi5hxy0Fu1qpEwc3WT6TeXursDsI2VMM152S9Bv9wUPudJjNUUEtx0neF9Y7RPjKWAB+0SJ
 HnHIK2VwerYJuoej15wOZSbjfzZDSeauTujTiryc9gncxxA/bYJ7s6QkFtchBziimjyg5PDBP
 wWbTs5Rar0vzMsgnlivl9pWQYCFIRee44x5xop+0HM066DynVvSpA8+wOuFmZYd0YPAUTpr/A
 Zva5M73am/gGIj3KNelE7xJlQmlZLN3P/bu8IjGNUZCkp36VO1BU596KXj9y60B4ziWWRq3mn
 iJkVJJ8OTfn4TPg9KaTxY/hnGV8n8AeWUDLXEn0vswqsWeZRp3n1uX+qOepHCmEyBvGGYEna7
 VUTGehMl0rY4tBHqrn4O4j+kg3NpAArag1jiZL0Emg8xZIAW5aXwQZTBaCRSPGtUquEz0/Kxw
 u5xF+feVGkbvNIMB7ngZMr+wXoJW08R5ma64XsRrCip+YSx8bLn6wsF3TNZ3DgHCukZNmyy25
 KXUiu5XSeu5MvLxwibG2JX/ZbAVJAv2abzng2xuCxWLGboC4I55r/KTas6NvvQ48+ijjYT4eL
 fndSWDEllYZN5oMa9CGYDQbHa2EXfTKz0tuybn41dGDDGiTTlpMyBks+2b+PYsrq7GxdCL4K6
 GBQVKhQg3NLVbGGYUeU1wBJU7Uoh5Cj7nuyfToDKBmygTrInlW+ckhzYvAX0cI7u3VPx3hMi1
 ZcsYTIYbv0Hu1WK7yyspd/sF3lGyfqj5dt3okNM2QjB1dwXHa4s+YLuWrU3VBJLF8S5Nv/h1f
 wYhq3IGHb+v2CsZWNd7oOYzqrWI05Z8L0ge4QFAsxU3pnhZj5HXaUShsSWOinK/6y39QHBrnd
 Y4yzujklt0LgGQ/3e2cyHM5ABE1RnLWajHacrFxPtjGrakcGOY/54WH0sjkCsiISIZjmLcloW
 oxaf2CGG3SG4SFe7AiAhtF8cAOqt65Kou1OOdl85BAecMHy8grj1/d9AVYqHeYWeFXw12pGGj
 c13XPuKNZPOWTpFMC+1a68stKzmB4SbvHpyJIgJe0eDqRjQyQhHMsEZ0IiAcBULvJCrjH+LjT
 W+22kHxwLAK9WEO2eFNCs0koURAaG8+7GCqw2305KCYtBymlRUtjLcCNcArhrVrGlJyaQJsoW
 C1MBMwah6JNHC+oUaeXPetMvwl45ZBM9LEMfdVeGPlM2btJK3yHKzE2W3JBkSJ7jujs+um3R5
 wL4lVQu4qhnYtdiwz/Zzc1xm7ni7OG7R5h7kDqS42TbRpEfS0Isl0H+UAlWbY2V+XeTGGE9yJ
 66dXBNUk+0KJHfF+valXVNfE+UfFKRx9kfLSoa9+n+LTFtUb8ZkW8thCvNeMpd+EP9TWz7zLt
 olNsCO4XbFlsFtEKyz1qOxFpYF23M9boje/2WFcLGseU9wNMNjinzpaZKN7UBPBQo3K53bIGK
 DbDGyymhNiJmXXYpQSKREl7SjLcweabBBJe7a9gmHCDoOJApQL22Ziytvha2HGV5Oc7LhpXoM
 oW+4opYqc+vbzNzDguCJdlV5lt9KYssdQLm3nbhDoril8s8I0gQdNpDJ2D2894LAHu4+8pY/v
 gBQ99k7sNXZz/euK/OYW8UqZnBvt4KbapJibPqgyk3mIg7lpOivm2ecf0UWmXQJO5VMw3++ea
 iYs3yoEx8yWOJgFD2x5x2MZTZkM3yBKKrOx7DhJeV6JaEICu9oUdh07u/cD6iUxL5PrFJ3INL
 LXWJYHdU47iH9YDLrP5OIoPs5iGtsPzPfQm6OIPEwvuuNakoDq/T97/htWggXG456TZcS6pba
 ZTeL0yovqMV1mhNecl9oqRpq1yO7P67wwWFfNPIAen5D488S1MkxmHVlbRNOc5b7xxJwlEk/e
 pk46URQcF2N0awe+7JD8j62UWuKj98LYc04C8I5jyollKV0KTIZsiyZMeTwgWFEZgmEfd08zG
 7Taa3S++tAkc1SLGz3bUKyFx84d/AmG77Zs1NrfQ3n1ce/rJtIA7C9AAebKUuWtffzWLIHlGU
 kcVbXZdC/vSnNZhmmFE+chtZcfOPuHSzPW5TWNGY0LIw3BktPlXnL0HI3AV6u5nrhTMF9n17/
 tRsYZrPZM/GfRR2XuSqi7bpAvJmGS5KxmozRFkIsfl+MGLUi8eef52yL6iQMr/XwLHP59yaEm
 eBF/1x4Z/ae8MsX5c0Aa/zlNRTI/+mgc95e2fFRqe+wnwI5o0sPQaBmKPyZNvKnhkNw0yR9wO
 T9enk/QMTkf4K5HmR3TbBuvsYNLABEvFSfWT0bGWrOKUeSSI9JaErDCFsadX5Jfh0j7lSoZiK
 jOtaisx9X8bd+6bSRIMRci1/DEx4IAu11ZxhXebiw2xlUNXZH5edl7jpOmVLu5/Jx+jgfUt6k
 /CVsABZR8Hl6b1RCKhz+eodMS+olTRYcCrE4VwtzBbiDqbOf0YNl4dKhHxe6+fIciDyD9xys3
 plbLPwRnCnAvQCitl8VZwLpTOrFMQ5vuUi3sKVSEvd2uLVxpRBRloD8pOqranW8A1IxZQSxVp
 JCnNQf8adViArLWr/nyapgTmr2f6U2yNH7vvJPDEUWoSwv79Eay7O7E8iCeGZ17rKn8kKORZY
 +adWqjC15To61kLYX+pbR3YorUsDz62oyhcnxu1jNNFmce642fVh8NXBppgETdQPjiqEtQiRS
 BO/VzAzj6UYOAkllpBaPSMu+zEiRy98d2zg/6FsSyPJh0/vZ43NxLf1dPr1PH7mChxgj0QT1R
 Cu4L2QI3PmIBtj8dvusE9VwvvgaGe/R0ydSxI0ck/QdH9IRpsydvXz92u81GuvomlmIQNgB/8
 SCUktUAySqKlU63PqQmXlvPGHpCVgmi+bKDa8Y4dtfTcgwET3xXkJlY5rilv0K+03MCXwzDoW
 Oypw2Vj2ynmCWPj9Nhq3UpxhSaBn3equyZZl0fvVE/srB3fyPpRV5aSTEr4m2E3D2derZgTG4
 52LRqYoTieXOw1neMMuzwR2iYJL2bibxFnH2/W4XHXEK9gCBPHDtF3YYpUy/h+8QxVE8ge6TE
 0DHBOv8Xto22zC9i0WewuBv5R6yZbQoO1FiJacCejisUOxwX5xwbW50kPiLk0d8RXR/vW+vXA
 aYiEn/A2vcweTFYm/JNX3yH7cmuPR2TG07wT175pAa6AFB/bOHQBmNK/dk8thPuKxdGg2+qMy
 dIC3ZjHTvuiV0ry9vZw8/f2TV6VLKWu1GxH6PYtyitbGPo5OlEbJOt8J6iNCL+DuG3jCXTf8N
 UjSONdDc/FM2tpEAEaPKeRIY0Ogq1D5cUX3rxdlCKRjoMTX4FaQRHnHanxRYdZN756FSdPT6U
 LAh84IiXmgX1NlGKZVU0rF7AH5OGFfha29MgD6u9ewhpOGgzOGpz/LcoCMQ1RqEkhatFaEa9Z
 PzAI79Yx2f1gDrHDP7uB9mnoJCLdlO/HNNvDMZhMwL29GCi6JXV6Ifd4WD3FcNywxW8rkHTCW
 kEYIKwvbajnma0qyTp4ANpOmLho6OUHynrl2PBmSXoBOpTB+XqJK7ODFRjuBtwjOH9jHhuuH6
 1bQ2CWs0cx4WBuJy8mPGzq7viJ4Z7dsaYRC11ceUSpPSC+rTPit6g590lIztRhayPj+gFWafC
 THztLt5YPRzukkWXnjwjHa8PVfyjwPVXk8Wj81KBYTqCBQyP+lr56YCQnXWLo7jxkPzCF+WIJ
 hlaiRYz51pSEnYaak31vLez3D1SA1aWdEmETSJVvwPLA30ob0HL1AIEQ3aJgllbD+PYl9PW9c
 Nqkk4RrC5m4GSMztfisG20/Hvl8+wxdnjfqPucwYZfV8M14SELIhDn6KHPyp/rJJ+BRpdnu5S
 ivRB7rc21F9/DfrrJKQzrMqk1tH1lEMwFJSKUnLa0BErLPDzltmNXZNsB1Q5W9DeHdiepTISS
 EQPDFpgIAU8nvCyRKj/xRVZJnvWZdOx5qxit7mxolubu1xxpeDbSsYtxruiouOL2pwbAvZ+o2
 VXCVAQsEk3irskYjIFw9lcg+u1G4zsKzIR06ygzanfejOmnCi64vKPtgyCViOAOrdTyQybbra
 rRAYeuFLAeIiHOv15hvFzgar5CkTG8gk/0fewXLb4P0o/V4Y9JMqPWb02+VgxzcZmZ2/Pf2AI
 J0hznbWrB49iXXvURqIAvtHGJ0+xF/UEEBzc43VVq3+0FUHH0rUgnJNbhyQC2AZ4eLIC6lPKY
 1UwX3d04A8uFnPBvnyNku7SHnmohB/t7Nb2MqYiU7hB1P4/ut0+Q0Cqpd7NATOfTVhgTeIHY7
 idoAQrgwvc6GPjTY/+SSaWkUpeeYZgVXnVpH/h+V5Ei16UZt3+D1mTVmLzfXCIpDXFlkZw3iM
 2D58u2Zp8ouZQ1g4NRWYIx+uAnLV2rSN2ZK5w69AUxSsx2Rw6ApAPxV119C9mWzhSnlZFNdQm
 M+gSpVpFEwcNMBdQuopCuOEi96rtmPAy8XouXD31HYoSW8bEf3dBbN7SUOgvs64YxdvPvzW/d
 mW0wWOf6fCUft/cwI2Db7s+GM5l0zm2LM7nnkDWjLb5Uc+nZhM7haaoU+rFDYpsOmP+eueoEQ
 t66WmimjNHAiyUAWzk68yU4h1fd+r48vLkIL8MMk+uRgT6irkoXA2Jv2kavHf3cUR/8YHNBe9
 CpLbXlY0rHJ5T0YBALon9cueH6Ofw9EFP4g1stCzfmAWFLwa57y9+pvqZBa9XOOLX0Giqwj1Z
 rdjK+faMf03M/Uw3kiHMHbYhJM/bRAsb+b6GX6RW5zgX62WV8hEQPzEgGesnr7iMCFwQ3GzLB
 1VvKlYjTa1x2tD2b8aNCOa4eBuOJsS6abQJanaHwKnsAcM1eNTbLC2XU1PrkMwYlKqXCa4/8U
 iprMlmC/TPuDpy4hvRzKS2tL1tJCGjC8SCcNceQyUp071ZgwVsy+P0igTf7mhhDawgHrQxAPh
 3EFjA9YnWpSWOr8fi5hVo/LPgPwVpjRAr7OT3YAH5hp06HkzYVTVMqX9pjoMgAvdJ5rSKe8o9
 MOY7Cg+QAms/Nu0ZppL8InFqEKvtD7c3xOICDfafknWDdTGdA9twAMm4olYp5jtsCJmCXv27U
 e6HAw42PH/Hy1PLlQxtw1eH/f+xqUq4Wxd2pq18axXEk/w73GzPgHVIRQpLSSqMDMIKCC/IOb
 oAG96y+u7HDQ4kEWQLirOu4MzypoDSEVAT27Y4Fa5eq6R6xRGBNH92z7z0yUHQ96dJ3uwOVF7
 CqauvCRFJgKEar7y8eHZYsGwtWFVXajNGQ+K1oHi1D+rNon7EkKpz/zqTd++8VXdPFb3AzjfK
 B1zN90ZyCMgMg2Zi1ANF9VTy5gkSmlwmW2EFTzMYNbQlBw5vbFgyE42vg1gPZBqfNmnyMcUxa
 hnoIpvxpAOgnx+yQd7mgAtcMx3zBeHc4hCMSMG5yE/Jq2TxZ6sHcmAUQRAvbkRdqJYP9SfD2k
 KSzvA6Dqbnol9v89L4Rmaz5MmesWXU/wuD



=E5=9C=A8 2026/11/30 00:01, Ismael Luceno =E5=86=99=E9=81=93:
> A data balance copies every data extent whole, including bytes that no
> file references. Those dead bytes stay allocated, and an overwritten
> file keeps its old extents until every reference to them is gone.
>=20
> This series copies only the referenced bytes. For each old extent, the
> referenced ranges are collected and laid out in one new allocation, and
> each file extent is remapped to its own range. Dead bytes are not copied=
,
> so they are freed with the old block group.

Won't this introduce extra backref walk during relocation?
That can be very expensive for heavily shared data extents, meanwhile=20
may even not result any space saving.


Despite the above backref overhead, the idea of removing bookend extents=
=20
at relocation time is pretty clever.
This solution avoids the heavy backref tax at extent truncation time.


But sashiko is already reporting 9 high level problems and 11 medium=20
level bugs, I think you would like to get them addressed.

Thanks,
Qu

>=20
> Patches 2-6 support this change: a helper that preallocates one allocati=
on
> for several file extents, NOCOW writeback into relocation extents, a sca=
n
> of the running transaction for references, a retry for references that
> survive the update stage, and a group length derived from its members.
>=20
> Testing
>=20
> Measured in QEMU guests, one run per kernel. Base is f2805cb. Series is
> this six-patch series. Every run passed btrfs check. Timings are not
> reported, because they varied more between runs than between kernels.
>=20
> - Holes: a 64 MiB extent with 16 dead 1 MiB holes, then a balance. Data
>    used 80 MiB -> 64 MiB (base -> series). Extents stay at 33.
> - Random overwrites: a 256 MiB file with 600 random 4 KiB overwrites, th=
en
>    a balance. Data used 258.32 MiB -> 258.32 MiB (base) and 258.32 MiB -=
>
>    256.00 MiB (series).
> - Read: a 64 MiB file written as 32 2 MiB chunks with 1 MiB overwritten =
in
>    the middle of each, then a direct sequential read. Device read reques=
ts
>    136 -> 136 (base) and 136 -> 134 (series).
> - Overhead: the same layout, a balance, then a rewrite of the first 80%.
>    Whole extent bytes are the distinct on-disk extents the file referenc=
es,
>    at full size. Overhead is whole minus referenced (64 MiB).
>=20
>    Base: whole 96 -> 96 -> 72 MiB; overhead 32 -> 32 -> 8 MiB (write,
>          balance, rewrite)
>    Series: whole 96 -> 64 -> 65 MiB; overhead 32 -> 0 -> 1 MiB
>=20
>    Metadata after the balance: base 288 KiB, series 240 KiB.
>=20
> - xfstests: the existing trim test passes on the series. The new tests i=
n
>    the xfstests series (btrfs/361-363) pass on the series with zero byte=
s
>    left beyond the file size, and fail on base with 16 MiB, 2.33 MiB and=
 8
>    MiB left.
>=20
> The three tests are sent to fstests@vger.kernel.org as a separate series=
,
> submitted together with this one:
> "[PATCH 0/3] btrfs: test that balance frees dead bytes of data extents".
>=20
> Ismael Luceno (6):
>    btrfs: add prealloc helper for sharing one allocation
>    btrfs: allow NOCOW writeback into data relocation extents
>    btrfs: relocate only referenced bytes of a data extent
>    btrfs: scan the running transaction for data extent references
>    btrfs: retry a block group that references survive the update stage
>    btrfs: derive relocation group length from its members
>=20
>   fs/btrfs/btrfs_inode.h | 14 ++
>   fs/btrfs/inode.c       | 182 ++++++++++++++-
>   fs/btrfs/relocation.c  | 505 ++++++++++++++++++++++++++++++++++-------
>   3 files changed, 613 insertions(+), 88 deletions(-)
>=20

